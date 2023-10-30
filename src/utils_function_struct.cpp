#include "../include/utils_function_struct.hh"
#include "../include/utils_function_import.hh"
#include "../include/utils_function_sql.hh"

#include <iostream>
#include <sstream>
#include <cassert>
#include <set>

namespace UtilsFunctionStruct {

using namespace std;

std::string DataType::get_table_name() const {
    return UtilsFunctionStruct::string2TablableString(this->m_data_type_name);
}

std::string DataType::get_part_column_name() const {
    return "ret";
}

std::string DataType::get_full_column_name() const {
    return get_table_name() + "." + get_part_column_name();
}

std::string Expr::to_string() const {
    std::stringstream ss;
    this->print(ss);
    return ss.str();
}

std::string FunctionSignature::get_table_name() const {
    return m_function_identifier;
}

std::string FunctionSignature::get_part_column_name_for_nth_arg(int nth) const {
    assert(0 <= nth && nth < m_arguments.size());

    return "x" + std::to_string(nth);   
}

std::string FunctionSignature::get_full_column_name_for_nth_arg(int nth) const {
    return get_table_name() + "." + get_part_column_name_for_nth_arg(nth);
}

std::string FunctionSignature::get_part_column_name_for_ret() const {
    return "ret";
}

std::string FunctionSignature::get_full_column_name_for_ret() const {
    return get_table_name() + "." + get_part_column_name_for_ret();
}

std::ostream & operator << (std::ostream & out, FunctionSignature const & func) {
    out << func.m_function_name;

    bool isfirst = true;    
    for (const auto & type : func.m_arguments) {
        if (isfirst) {
            out << " ( ";
        } else {
            out << " , ";
        }
        out << type.m_data_type_name;
        isfirst = false;
    }

    out << " ) -- " << func.m_function_identifier;

    return out;
}

std::ostream& operator<<(std::ostream& out, const Expr & obj) {
    obj.print(out);
    return out;
}

void FunctionExpr::print(std::ostream& out) const {
    this->m_function.m_format(out, this->m_sub_exprs);
}

void ColumnExpr::print(std::ostream& out) const {
    out << this->m_column_name;
}

void LiteralExpr::print(std::ostream& out) const {
    out << this->m_literal_str;
}

void LiteralAlia::print(std::ostream& out) const {
    out << this->m_alia_name;
}

void FromClause::print(std::ostream& out) const {
    
    if (this->m_alias.size() == 0) {
        return ;
    }

    out << "FROM ";

    bool is_first = true;

    for (const auto & alia : this->m_alias) {

        if (is_first) {
            is_first = false;
        } else {
            out << ", ";
        }

        out << *alia;
    }
}

void SelectStatement::print(std::ostream& out) const {

    out << "SELECT ";
    out << *(this->m_expr);
    out << " ";
    out << *(this->m_from_clause);

}

FunctionFormatType getDefaultFunctionFormat(
    std::string const& function_name) {
    return [function_name](std::ostream & out, std::vector<std::shared_ptr<Expr> > const & exprs) {
        out << function_name << "(";
        bool is_first = true;

        for (const auto & expr : exprs) {
            if (is_first) {
                is_first = false;
            } else {
                out << ", ";
            }

            out << *expr;
        }

        out << ")";
    };
}

FunctionFormatType getFunctionFormatFromBoostFormat(boost::format const& format) {
    
    return [format](std::ostream & out, std::vector<std::shared_ptr<Expr> > const & exprs) {

        auto format_dynamic = format;
        
        for (const auto & expr : exprs) {
            format_dynamic % expr->to_string();
        }

        out << format_dynamic.str();
    };
}

std::shared_ptr<SelectStatement> generateBaseSelect(FunctionSignature const & func_sign) {

    auto func_expr = std::make_shared<FunctionExpr>();

    func_expr->m_function = func_sign;
    auto arg_cnt = func_expr->m_function.m_arguments.size();
    func_expr->m_sub_exprs.resize(arg_cnt);

    for (int i = 0; i < arg_cnt; ++ i) {
        auto column_name = func_sign.get_full_column_name_for_nth_arg(i);
        // auto column_name = func_sign.m_function_identifier + "_v" + "." + "x" + std::to_string(i);
        auto column_expr = std::make_shared<ColumnExpr>();

        column_expr->m_column_name = column_name;
        column_expr->m_type = func_expr->m_function.m_arguments[i];
        func_expr->m_sub_exprs[i] = column_expr;
    }


    auto alia = std::make_shared<LiteralAlia>();
    alia->m_alia_name = func_sign.get_table_name();
    // alia->m_alia_name = func_sign.m_function_identifier + "_v";

    auto from_clause = std::make_shared<FromClause>();
    from_clause->m_alias.push_back(alia);

    auto select_stmt = std::make_shared<SelectStatement>();
    select_stmt->m_expr = func_expr;
    select_stmt->m_from_clause = from_clause;

    return select_stmt;
}

void dfsExpr(std::shared_ptr<Expr> & expr,
             std::function<void(std::shared_ptr<Expr> &)> const& loop_func) {
    
    loop_func(expr);
    for (auto & sub_expr : expr->get_sub_exprs()) {
        dfsExpr(sub_expr, loop_func);
    }
}

void substitutionColumnsToSelectExpr(
    std::shared_ptr<SelectStatement>& select_stmt,
    std::string const& src_column_name,
    std::shared_ptr<SelectStatement> const & target_stmt) {
    
    /**
     * @brief Substitute the src column name in expr to target function
     * expression.
     */

    std::vector<std::reference_wrapper<std::shared_ptr<Expr> > > expr_to_substitute;

    auto loop_func_substitution =
        [src_column_name, &expr_to_substitute](std::shared_ptr<Expr>& expr) {
            auto column_expr = dynamic_pointer_cast<ColumnExpr>(expr);

            if (column_expr) {
                // std::cerr << "current column_expr = " << column_expr->m_column_name << " (" << column_expr << ")" << std::endl;
                if (column_expr->m_column_name == src_column_name) {
                    expr_to_substitute.push_back(std::ref(expr));
                }
            }
        };
    
    dfsExpr(select_stmt->m_expr, loop_func_substitution);

    // std::cerr << "n expr to substitute: " << expr_to_substitute.size() << std::endl;

    for (auto & expr_ref : expr_to_substitute) {
        auto target_stmt_copy = target_stmt->m_expr->clone();
        expr_ref.get() = target_stmt_copy;
    }


    /**
     * @brief Add the table name to the from clause if not exist.
     */

    std::set<std::string> unresolved_alias;

    for (auto & alia : target_stmt->m_from_clause->m_alias) {
        auto literal_alia = dynamic_pointer_cast<LiteralAlia>(alia);

        if (literal_alia) {
            auto alia_name = literal_alia->m_alia_name;
            unresolved_alias.insert(alia_name);
        }
    }

    for (auto & alia : select_stmt->m_from_clause->m_alias) {
        auto literal_alia = dynamic_pointer_cast<LiteralAlia>(alia);

        if (literal_alia) {
            auto alia_name = literal_alia->m_alia_name;
            unresolved_alias.erase(alia_name);
        }
    }

    auto & cur_alias = select_stmt->m_from_clause->m_alias;

    for (const auto & alia_name : unresolved_alias) {
        auto alia = std::make_shared<LiteralAlia>();
        alia->m_alia_name = alia_name;
        cur_alias.push_back(alia);
    }
}

void substitutionColumnsToFuncExpr(
    std::shared_ptr<SelectStatement>& select_stmt,
    std::string const& src_column_name,
    FunctionSignature const& sign_of_target_func) {
    /**
     * @brief Substitute the src column name in expr to target function
     * expression.
     */

    std::vector<std::reference_wrapper<std::shared_ptr<Expr> > > expr_to_substitute;

    auto loop_func_substitution =
        [src_column_name, &expr_to_substitute](std::shared_ptr<Expr>& expr) {
            auto column_expr = dynamic_pointer_cast<ColumnExpr>(expr);

            if (column_expr) {
                std::cerr << "current column_expr = " << column_expr->m_column_name << std::endl;
                if (column_expr->m_column_name == src_column_name) {
                    expr_to_substitute.push_back(std::ref(expr));
                }
            }
        };

    dfsExpr(select_stmt->m_expr, loop_func_substitution);

    std::cerr << "n expr to substitute: " << expr_to_substitute.size() << std::endl;

    for (auto & expr_ref : expr_to_substitute) {
        auto base_expr = generateBaseSelect(sign_of_target_func);
        expr_ref.get() = base_expr->m_expr;
    }


    /**
     * @brief Add the table name to the from clause if not exist.
     */

    auto base_expr = generateBaseSelect(sign_of_target_func);
    std::string target_alia_name;
    
    for (auto & alia : base_expr->m_from_clause->m_alias) {
        auto literal_alia = dynamic_pointer_cast<LiteralAlia>(alia);

        if (literal_alia) {
            target_alia_name = literal_alia->m_alia_name;
            break;
        }
    }

    bool function_table_already_in_alias = false;

    for (auto & alia : select_stmt->m_from_clause->m_alias) {
        auto literal_alia = dynamic_pointer_cast<LiteralAlia>(alia);

        if (literal_alia) {
            if (literal_alia->m_alia_name == target_alia_name) {
                function_table_already_in_alias = true;
                break;
            }
        }
    }

    if (!function_table_already_in_alias) {
        auto & cur_alias = select_stmt->m_from_clause->m_alias;
        auto & target_alias = base_expr->m_from_clause->m_alias;

        cur_alias.insert(cur_alias.end(), target_alias.begin(),
                         target_alias.end());
    }
}

// Test the simple substitution operation.
void test() {
    DataType type;
    FunctionSignature func;
    func.m_function_name = "jsonb_object_agg";
    func.m_function_identifier = "jsonb_object_agg";
    func.m_format = getDefaultFunctionFormat(func.m_function_name);
    func.m_arguments = { type, type, type };

    // std::shared_ptr<ColumnExpr> c1(new ColumnExpr), c2(new ColumnExpr),
    //     c3(new ColumnExpr);
    // std::shared_ptr<LiteralExpr> c4(new LiteralExpr);

    // c1->m_column_name = "c1";
    // c2->m_column_name = "c2";
    // c3->m_column_name = "c3";
    // c4->m_literal_str = "'1234'";

    // FunctionExpr expr;
    // expr.m_function = func;
    // expr.m_argument_exprs = std::vector<std::shared_ptr<Expr>>(
    //     {c1, c2, c3, c4});

    // std::cerr << expr << std::endl;
    // std::cerr << *generateBaseSelect(func) << std::endl;

    auto func_select = generateBaseSelect(func);

    substitutionColumnsToFuncExpr(func_select, func.get_full_column_name_for_nth_arg(0), func);
    substitutionColumnsToFuncExpr(func_select, func.get_full_column_name_for_nth_arg(0), func);

    std::cerr << *func_select << std::endl;
}

void test2() {

    std::vector<FunctionSignature> funcs = {
        importFunctionSignatureFromVector({"ABS", "", "INT", "INT"}),
        importFunctionSignatureFromVector({"&", "( %1% & %2% )", "INT", "INT", "INT"}),
        importFunctionSignatureFromVector({"CAST", "CAST ( %1% AS FLOAT )", "FLOAT", "ANY"}),
        importFunctionSignatureFromVector({"MAX", "", "INT", "INT", "INT"})};
    
    for (const auto & func : funcs) {
        std::cerr << func << std::endl;
        std::cerr << SQL::generateCreateTableStatementForMagicValue(func) << std::endl;
        std::cerr << SQL::generateBaseSelectFromFunc(func) << std::endl;
        std::cerr << exportFunctionVectorToCsvString(std::vector<std::vector<std::string> >{ exportFunctionSignatureToFunctionVector(func) }) << std::endl;
    }
}
}
