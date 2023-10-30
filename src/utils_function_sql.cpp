#include "../include/utils_function_struct.hh"
#include "../include/utils_function_sql.hh"
#include <boost/algorithm/string/join.hpp>

#include <set>

namespace UtilsFunctionStruct {
namespace SQL {

std::string generateRemoveTable(std::string const & table_name) {
    return "DROP TABLE " + table_name;
}

std::string generateCreateTableStatementFromDataType(DataType const & datatype) {
    std::string create_table_stmt =
        "CREATE TABLE " + datatype.get_table_name() + " ( " + datatype.get_part_column_name() + " " + datatype.m_data_type_name + " )";
    
    return create_table_stmt;
}

std::string generateCreateTableStatementForMagicValue(
    FunctionSignature const& func) {
    
    std::string create_table_stmt = "CREATE TABLE " + func.get_table_name() + " ( ";

    create_table_stmt += func.get_part_column_name_for_ret() + " " + func.m_ret.m_data_type_name;

    int i = 0;
    for (const auto & type : func.m_arguments) {
        create_table_stmt += ", " + func.get_part_column_name_for_nth_arg(i) + " " + type.m_data_type_name;
        ++ i;
    }

    create_table_stmt += " );";

    return create_table_stmt;
}

std::string generateBaseSelectFromFunc(FunctionSignature const& func) {
    return generateBaseSelect(func)->to_string();
}

std::string generateInsertAllNullValue(FunctionSignature const & func) {

    std::vector<std::string> all_null_values(func.m_arguments.size() + 1, "NULL");
    std::string result = "INSERT INTO " + func.get_table_name() + " VALUES (" + boost::algorithm::join(all_null_values, ",") + ")";

    return result;
}

std::string generateInsertStmt(std::string const& table_name,
                               std::vector<std::shared_ptr<Expr>> const& exprs) {
    std::string stmt = "INSERT INTO " + table_name + " VALUES ";

    for (int i = 0; i < (int) exprs.size(); ++ i) {
        if (i > 0) {
            stmt += ", ";
        }

        stmt += "(";
        stmt += exprs.at(i)->to_string();
        stmt += ")";
    }

    return stmt;
}

std::string generateInsertStmtTuples(std::string const & table_name,
std::vector<std::string> const & part_column_names,
std::vector<std::vector<std::shared_ptr<Expr> > > const & tuple_exprs) {

    std::string stmt = "INSERT INTO " + table_name + "(" +
                       boost::algorithm::join(part_column_names, ", ") +
                       ") VALUES ";
    
    for (int i = 0; i < (int) tuple_exprs.size(); ++ i) {
        if (i > 0) {
            stmt += ", ";
        }

        stmt += "(";

        for (int j = 0; j < tuple_exprs[i].size(); ++ j) {
            if (j > 0) {
                stmt += ", ";
            }

            stmt += "(";
            stmt += tuple_exprs[i][j]->to_string();
            stmt += ")";
        }

        stmt += ")";
    }

    return stmt;
}

std::vector<std::string> generateSplittedInsertStmts(std::string const& table_name,
                               std::vector<std::shared_ptr<Expr>> const& exprs) {
    std::string stmt = "INSERT INTO " + table_name + " VALUES ";

    std::vector<std::string> stmts;

    for (int i = 0; i < (int) exprs.size(); ++ i) {
        stmts.push_back(stmt + "(" + exprs.at(i)->to_string() + ")");
    }

    return stmts;
}

std::shared_ptr<SelectStatement> generateSQLForCheckingTypeCast(
    std::string const& from_expr, std::string const& to_type,
    boost::format const& cast_syntax_format) {

    boost::format cast_format = cast_syntax_format;
    cast_format % from_expr % to_type;

    auto cast_expr = std::make_shared<LiteralExpr>();
    cast_expr->m_literal_str = cast_format.str();

    auto select_stmt = std::make_shared<SelectStatement>();
    auto from_clause = std::make_shared<FromClause>();

    select_stmt->m_expr = cast_expr;
    select_stmt->m_from_clause = from_clause;
    
    return select_stmt;
}

std::shared_ptr<SelectStatement> generateSQLForCheckingTypeCast(
    std::string const& from_expr, boost::format const& cast_syntax_format) {
    boost::format cast_format = cast_syntax_format;
    cast_format % from_expr;

    auto cast_expr = std::make_shared<LiteralExpr>();
    cast_expr->m_literal_str = cast_format.str();

    auto select_stmt = std::make_shared<SelectStatement>();
    auto from_clause = std::make_shared<FromClause>();

    select_stmt->m_expr = cast_expr;
    select_stmt->m_from_clause = from_clause;

    return select_stmt;
}

std::shared_ptr<SelectStatement> generateBaseSelectFromFuncFromTypePreValues(
    FunctionSignature const& func_sign) {
    auto func_expr = std::make_shared<FunctionExpr>();

    func_expr->m_function = func_sign;
    auto arg_cnt = func_expr->m_function.m_arguments.size();
    func_expr->m_sub_exprs.resize(arg_cnt);

    std::set<DataType> appeared_datatypes;

    for (int i = 0; i < arg_cnt; ++i) {

        auto datatype = func_sign.m_arguments[i];

        auto column_name = datatype.get_full_column_name();
        auto column_expr = std::make_shared<ColumnExpr>();

        column_expr->m_column_name = column_name;
        column_expr->m_type = func_expr->m_function.m_arguments[i];
        func_expr->m_sub_exprs[i] = column_expr;

        appeared_datatypes.insert(datatype);
    }

    auto from_clause = std::make_shared<FromClause>();

    for (const auto& datatype : appeared_datatypes) {
        auto alia = std::make_shared<LiteralAlia>();
        alia->m_alia_name = datatype.get_table_name();
        from_clause->m_alias.push_back(alia);
    }

    auto select_stmt = std::make_shared<SelectStatement>();
    select_stmt->m_expr = func_expr;
    select_stmt->m_from_clause = from_clause;

    return select_stmt;
}

}  // namespace SQL
}  // namespace UtilsFunctionStruct