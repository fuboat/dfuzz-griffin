#ifndef UTILS_FUNCTION_STRUCT
#define UTILS_FUNCTION_STRUCT

/**
 * 谢兴宇说要多写点注释。所以你看到了很多注释。
*/

#include <vector>
#include <string>

#include <iostream>
#include <functional>
#include <memory>
#include <type_traits>

#include <boost/format.hpp>

namespace UtilsFunctionStruct {

struct DataType {
    std::string m_data_type_name;

    DataType() = default;
    DataType(std::string const & data_type_name):
        m_data_type_name(data_type_name) {}

    bool operator == (DataType const & t) const {
        return this->m_data_type_name == t.m_data_type_name;
    }

    bool operator < (DataType const & t) const {
        return this->m_data_type_name < t.m_data_type_name;
    }

    std::string get_table_name() const;
    std::string get_part_column_name() const;
    std::string get_full_column_name() const;
};

extern const DataType T_INT4, T_INT8;
extern const DataType T_FLOAT4, T_FLOAT8;
extern const DataType T_TIME, T_DATETIME, T_TIMESTAMP, T_DATE;
extern const DataType T_TEXT, T_CHAR, T_VARCHAR;

struct Expr;

using ExprVec = std::vector<std::shared_ptr<Expr>>;

struct Expr {
    // virtual std::ostream& operator<<(std::ostream&) const;
    virtual void print(std::ostream& out) const = 0;
    std::string to_string() const;

    friend std::ostream& operator<<(std::ostream& out, const Expr& obj);
    virtual ExprVec & get_sub_exprs() { return m_sub_exprs; };
    virtual ExprVec const & get_sub_exprs() const { return m_sub_exprs; };
    virtual std::shared_ptr<Expr> clone() const = 0;

    ExprVec m_sub_exprs;
};

template <typename Derived, typename Base,
          typename = std::enable_if_t<std::is_base_of<Expr, Base>::value > >
struct Cloneable : Base {
   public:
    virtual std::shared_ptr<Expr> clone() const override {
        auto ret = std::make_shared<Derived>(static_cast<const Derived&>(*this));

        for (int i = 0; i < (int) this->m_sub_exprs.size(); ++ i) {
            ret->m_sub_exprs[i] = this->m_sub_exprs[i]->clone();
        }

        return ret;
    }
};

using FunctionFormatType =
    std::function<void(std::ostream&, std::vector<std::shared_ptr<Expr>> const&)>;

struct FunctionSignature {
    DataType m_ret;
    std::vector<DataType> m_arguments;
    std::string m_function_identifier;
    std::string m_function_name;
    FunctionFormatType m_format;

    std::string get_table_name() const;
    std::string get_part_column_name_for_nth_arg(int nth) const;
    std::string get_full_column_name_for_nth_arg(int nth) const;
    std::string get_part_column_name_for_ret() const;
    std::string get_full_column_name_for_ret() const;
};

std::ostream & operator << (std::ostream & out, FunctionSignature const &);


/**
 * @brief The expr representing literal values.
 * For example, for integer: (m_type = INT, m_literal_str = "123456")
 *              for string:  (m_type = STRING, m_literal_str = "'123456'")
 * @author Jingzhou Fu
 * @since Sun Sep 03 2023
 */
struct LiteralExpr : Cloneable<LiteralExpr, Expr> {
    DataType m_type;
    std::string m_literal_str;

    virtual void print(std::ostream& out) const override;
};

struct ColumnExpr : Cloneable<ColumnExpr, Expr> {
    DataType m_type;
    std::string m_column_name;

    virtual void print(std::ostream& out) const override;
};

struct FunctionExpr : Cloneable<FunctionExpr, Expr> {
    FunctionSignature m_function;

    bool verify();
    virtual void print(std::ostream& out) const override;
};

struct Alia : Expr {
};

struct LiteralAlia : Cloneable<LiteralAlia, Alia> {
    std::string m_alia_name;

    virtual void print(std::ostream& out) const override;
};

struct JoinResult : Cloneable<JoinResult, Alia> {
};

struct FromClause : Cloneable<FromClause, Expr> {
    std::vector<std::shared_ptr<Alia>> m_alias;

    virtual void print(std::ostream& out) const override;
    virtual std::shared_ptr<Expr> clone() const override {
        auto ret = std::static_pointer_cast<FromClause>(
            this->Cloneable<FromClause, Expr>::clone());

        for (int i = 0; i < (int) m_alias.size(); ++ i) {
            ret->m_alias[i] = std::static_pointer_cast<Alia>(this->m_alias[i]->clone());
        }
        return ret;
    }
};

struct SelectStatement : Cloneable<SelectStatement, Expr> {
    std::shared_ptr<Expr> m_expr;
    std::shared_ptr<FromClause> m_from_clause;

    virtual void print(std::ostream& out) const override;
    virtual std::shared_ptr<Expr> clone() const override {
        auto ret = std::static_pointer_cast<SelectStatement>(
            this->Cloneable<SelectStatement, Expr>::clone());

        ret->m_expr = this->m_expr->clone();
        ret->m_from_clause = std::static_pointer_cast<FromClause>(this->m_from_clause->clone());
        return ret;
    }
};

FunctionFormatType getDefaultFunctionFormat(std::string const& function_name);
FunctionFormatType getFunctionFormatFromBoostFormat(boost::format const& format);

// struct Node {

// };

// struct FunctionNode {

// };

// struct ArgumentNode {
//     DataType m_data_type;
// };

// struct ReturnNode {
//     DataType m_data_type;
// };

void substitutionColumnsToFuncExpr(
    std::shared_ptr<SelectStatement>& select_stmt,
    std::string const& src_column_name,
    FunctionSignature const& sign_of_target_func);

void substitutionColumnsToSelectExpr(
    std::shared_ptr<SelectStatement>& select_stmt,
    std::string const& src_column_name,
    std::shared_ptr<SelectStatement> const & target_stmt);

std::shared_ptr<SelectStatement> generateBaseSelect(
    FunctionSignature const& func_sign);

void test();
void test2();
}
#endif