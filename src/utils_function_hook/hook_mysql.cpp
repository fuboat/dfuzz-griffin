#include "../../include/utils_function_hook/hook_mysql.hh"

#include <boost/algorithm/string/join.hpp>

#include <sstream>

namespace UtilsFunctionStruct {
namespace Hook {
void HookMysql::hook_function_sqls(FunctionSignature const& origin_func,
                                   FunctionSignature& hookfunc,
                                   std::vector<std::string>& stmts_for_hook) {
    
    /**/
    std::string drop_procedure_stmt, create_procedure_stmt, drop_function_stmt, create_function_stmt;

    auto procedure_name = "sp_" + origin_func.m_function_identifier;
    auto hook_function_name = "hook_" + origin_func.m_function_identifier;

    std::vector<std::string> sp_create_args;
    std::vector<std::string> func_create_args;
    std::vector<std::string> arg_column_names;

    for (int i = 0; i < (int) origin_func.m_arguments.size(); ++ i) {

        const auto & datatype = origin_func.m_arguments[i];
        auto column_name = origin_func.get_part_column_name_for_nth_arg(i);

        sp_create_args.push_back("IN " + column_name + " " + datatype.m_data_type_name);
        func_create_args.push_back(column_name + " " + datatype.m_data_type_name);
        arg_column_names.push_back(column_name);
    }

    sp_create_args.push_back("OUT " + origin_func.get_part_column_name_for_ret() + " " + origin_func.m_ret.m_data_type_name);

    std::vector<std::shared_ptr<Expr> > arg_column_name_exprs;

    for (const auto & column_name : arg_column_names) {
        auto expr = std::make_shared<LiteralExpr>();
        expr->m_literal_str = column_name;
        arg_column_name_exprs.push_back(expr);
    }

    std::stringstream ss;

    origin_func.m_format(ss, arg_column_name_exprs);

    auto native_call_stmt = ss.str(); 

    drop_procedure_stmt = (boost::format("DROP PROCEDURE %1%") % procedure_name).str();
    drop_function_stmt = (boost::format("DROP FUNCTION %1%") % hook_function_name).str();

    auto create_procedure_template = R"sql(
CREATE PROCEDURE %1%(%2%)
BEGIN
    DECLARE exit handler FOR SQLEXCEPTION, NOT FOUND
    BEGIN
        SET %3% = NULL;
    END;
    SET %3% = %4%;
END
)sql";

    auto create_hookfunc_template = R"sql(
CREATE FUNCTION %1%(%2%) RETURNS %3%
BEGIN
    CALL %4%(%5%);
    RETURN %6%;
END
)sql";

    auto create_procedure_template_format = boost::format(create_procedure_template);
    
    create_procedure_template_format % procedure_name;
    create_procedure_template_format % boost::algorithm::join(sp_create_args, ", ");
    create_procedure_template_format % origin_func.get_part_column_name_for_ret();
    create_procedure_template_format % native_call_stmt;

    auto create_hookfunc_template_format = boost::format(create_hookfunc_template);

    create_hookfunc_template_format % hook_function_name;
    create_hookfunc_template_format % boost::algorithm::join(func_create_args, ", ");
    create_hookfunc_template_format % origin_func.m_ret.m_data_type_name;
    create_hookfunc_template_format % procedure_name;

    auto result_column = "@" + origin_func.get_part_column_name_for_ret();
    arg_column_names.push_back(result_column);

    create_hookfunc_template_format % boost::algorithm::join(arg_column_names, ", ");
    create_hookfunc_template_format % result_column;

    create_procedure_stmt = create_procedure_template_format.str();
    create_function_stmt = create_hookfunc_template_format.str();

    hookfunc = origin_func;
    hookfunc.m_function_identifier = "t_" + hook_function_name;
    hookfunc.m_function_name = hook_function_name;
    hookfunc.m_format = getDefaultFunctionFormat(hook_function_name);

    stmts_for_hook = {
        std::string() + "SET GLOBAL log_bin_trust_function_creators = 1;",
        drop_procedure_stmt, drop_function_stmt, create_procedure_stmt,
        create_function_stmt};

    return;
}
}  // namespace Hook
}  // namespace UtilsFunctionStruct