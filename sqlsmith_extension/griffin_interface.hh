#ifndef GRIFFIN_INTERFACE_HH
#define GRIFFIN_INTERFACE_HH

#include <vector>
#include <tuple>
#include <string>
#include <set>

#include "schema.hh"

std::vector<std::string> griffin_generate_select(std::vector<std::string> const &current_col_names,
                                                 std::vector<std::string> const &current_col_types,
                                                 std::vector<std::string> const &current_table_names_of_cols,
                                                 int number_of_stmts_to_generate);

struct database_object
{
    int m_object_id;
    int m_parent_id;
    std::string m_object_name;
    std::string m_object_type;

    static const int npos = -1;

    database_object(int m_object_id, int m_parent_id,
                    std::string const &m_object_name,
                    std::string const &m_object_type);
};

struct GriffinSchema : public schema
{
    virtual std::string quote_name(const std::string &id)
    {
        return id;
    }
};

namespace SelectInterfaceV1
{
    using namespace std;

    // 假设当前数据库已经执行过语句 CREATE TABLE students(student_id INT);
    // schema:    ("information_schema", "SCHEMA",                        "")
    // table:     ("columns",            "TABLE",                         "information_schema")
    //            ("students",           "TABLE",                         "main")
    // columns:   ("student_id",         "INTEGER",                       "students")
    // functions: ("substr",             "FUNC_TEXT_1TEXT_2INTEGER",      "")
    // aggregates:("sum",                "AGG_INTEGER_1INTEGER",          "")
    // operators: ("+",                  "OPT_INTEGER_1INTEGER_2INTEGER", "")
    vector<string> griffin_generate_select(vector<string> const &names,
                                           vector<string> const &types,
                                           vector<string> const &parent_names,
                                           int number_of_stmts_to_generate);
}

namespace SelectInterfaceV2
{

    using std::string;
    using std::map;
    using std::get;
    using std::vector;
    using std::set;
    using std::tuple;
    using std::make_tuple;

    class GriffinSelectStmtGenerator
    {
    public:
        bool add_schema_info(string const &schema_name);
        bool add_table_info(string const &table_name, string const &schema_name);
        bool add_col_info(string const &col_name, string const &col_type, string const &table_name, string const &schema_name);

        // 告知要生成的语句的数量，生成器将通过参数 generated_select_stmts
        // 来传回生成的语句。如果生成失败，该函数返回 false。
        bool generate_select(int num_of_stmts, vector<string> const &selectable_tables, vector<string> &generated_select_stmts);

        // 该函数稍微特殊。它不指定 num_of_stmts；因为该函数生成的select语句，是用于校准类型系统的。
        bool generate_select(vector<string> &generated_select_stmts);

        // 在用户执行完上次执行的语句后，需要反馈给生成器一些信息（上次生成的那些语句哪些执行成功了，哪些执行失败了），用来校准生成规则。
        // 如果校准失败，该函数返回 false。
        bool feedback_select_execution_result(vector<bool> const &is_generated_select_stmts_executed_successfully);

        bool generate_select_v2_unfinished(vector<string> &generated_select_stmts);
        bool generate_select_v2_unfinished(int num_of_stmts, vector<string> const &selectable_tables, vector<string> &generated_select_stmts);
        bool feedback_select_execution_result_v2_unfinished(vector<bool> const &is_generated_select_stmts_executed_successfully);

        bool generate_select_v3_unfinished(vector<string> &generated_select_stmts);
        bool generate_select_v3_unfinished(int num_of_stmts, vector<string> const &selectable_tables, vector<string> &generated_select_stmts);

        string const &get_error_msg();

        GriffinSchema schema;

        using table_name_t = string;
        using schema_name_t = string;
        using column_name_t = string;
        using column_type_name_t = string;
        using schema_t = std::tuple<schema_name_t>;
        using table_t = std::tuple<schema_name_t, table_name_t>;
        using column_t = std::tuple<schema_name_t, table_name_t, column_name_t>;
        using column_with_type_t = std::tuple<schema_name_t, table_name_t, column_name_t, column_type_name_t>;

    private:
        string error_msg;

        map<tuple<table_name_t, schema_name_t>, table &> tabletuple_tableobject_map;
        map<string, map<string, map<string, string> > > schema_table_col_info;

        struct Properity {
            string function_name;
            int argc;

            static const int MAGIC_NUMBER = 123044683;

            Properity(string const &s, int _argc)
                : function_name(s), argc(_argc) {}

            static Properity fromFunctionInfo(string const &function_name, int argc) {
                return Properity(function_name, argc);
            }

            static Properity fromOperatorInfo(string const &operator_name) {
                return Properity(operator_name, MAGIC_NUMBER);
            }

            bool is_function_properity() const {
                return argc != MAGIC_NUMBER;
            }

            bool is_operator_properity() const {
                return argc == MAGIC_NUMBER;
            }

            bool operator < (const Properity & x) const {

                using p_t = std::pair<string const &, int>;

                return p_t(function_name, argc) <
                       p_t(x.function_name, x.argc);
            }
        };

        struct Properity_v2 {
            enum ObjectType { AGGREGATE, FUNCTION, OPERATOR };
            ObjectType object_type;
            string object_name;

            vector<string> arg_types;
            string ret_v_type;

            vector<bool> arg_types_to_check;
            bool ret_v_types_to_check;

            Properity_v2(ObjectType _object_type, string const &_object_name,
                         vector<string> const &_arg_types,
                         string const &_ret_v_types,
                         vector<bool> const & _arg_types_to_check,
                         bool _ret_v_types_to_check);

            bool operator<(const Properity_v2 &x) const {
                return std::make_tuple(object_type, object_name, arg_types,
                                       ret_v_type) <
                       std::make_tuple(x.object_type, x.object_name,
                                       x.arg_types, x.ret_v_type);
            }
        };

        vector<Properity> properities_to_check;
        set<Properity> properities_satisfied;

        vector<Properity_v2> properities_to_check_v2;
        set<Properity_v2> properities_satisfied_v2;

        enum ErrorType {
            SUCCESS, // 成功
            NO_TABLE, // 没有表
        };

        ErrorType err_type = SUCCESS;

        template <typename T>
        static const schema_name_t &get_schema_name(const T &obj) {
            return get<0>(obj);
        };

        template <typename T>
        static const table_name_t &get_table_name(const T &obj) {
            return get<1>(obj);
        };

        template <typename T>
        static const column_name_t &get_column_name(const T &obj) {
            return get<2>(obj);
        };

        template <typename T>
        static const column_type_name_t &get_column_type_name(const T & obj) {
            return get<3>(obj);
        };

        template <typename T> 
        static table_t obj2table(const T &obj) {
            return table_t(get_schema_name(obj), get_table_name(obj));
        }

        template <typename T>
        static string get_col_name_with_prefix(const T &obj) {
            if (get_schema_name(obj).empty()) {
                return get_table_name(obj) + "." + get_column_name(obj);
            } else {
                return get_schema_name(obj) + "." + get_table_name(obj) + "." + get_column_name(obj);
            }
        }

        template <typename T>
        static string get_table_name_with_prefix(const T &obj) {
            if (get_schema_name(obj).empty()) {
                return get_table_name(obj);
            } else {
                return get_schema_name(obj) + "." + get_table_name(obj);
            }
        }

        std::vector<schema_name_t> list_all_schemas() {
            std::vector<schema_name_t> result;

            for (const auto & schema_p : schema_table_col_info) {
                result.push_back(schema_p.first);
            }

            return result;
        }

        std::vector<table_t>
        list_all_tables() {

            std::vector<table_t> result;

            auto schemas = list_all_schemas();

            for (const auto & schema : schemas) {
                for (const auto & table_p : schema_table_col_info[schema]) {
                    result.push_back(std::make_tuple(schema, table_p.first));
                }
            }

            return result;
        }

        std::vector<column_t>
        list_all_columns() {
            std::vector<column_t> result;

            auto tables = list_all_tables();

            for (const auto &table : tables) {
                const auto &schema_name = std::get<0>(table);
                const auto &table_name = std::get<1>(table);

                for (const auto &col_p :
                     schema_table_col_info[schema_name][table_name]) {
                    result.push_back(
                        std::make_tuple(schema_name, table_name, col_p.first));
                }
            }

            return result;
        }

        std::vector<column_with_type_t>
        list_all_columns_with_types() {
            std::vector<column_with_type_t> result;

            auto col_list = list_all_columns();

            for (const auto & col : col_list) {
                const auto & schema = std::get<0>(col);
                const auto & table = std::get<1>(col);
                const auto & column = std::get<2>(col);
                result.push_back(std::make_tuple(
                    schema, table, column,
                    schema_table_col_info[schema][table][column]));
            }

            return result;
        }

        static string column_with_type2string(column_with_type_t const &);
        static string column2string(column_t const &);
    };
}

namespace SelectInterfaceV3
{
    using namespace std;

    class GriffinSelectStmtGenerator
    {
    public:
        /**
         * 向 select 语句生成器告知某个类型的信息
         *
         * e.g. this->add_type_info("INT");
         **/
        bool add_type_info(string const &type_name);

        /**
         * 向 select 语句生成器告知某个类型转换的信息
         *
         * e.g. this->add_type_convert_info("INT", "FLOAT");
         **/
        bool add_type_convert_info(string const &from_type_name, string const &to_type_name);

        /**
         * 向 select 语句生成器告知某个 schema 的信息
         *
         * e.g. this->add_schema_info("information_schema");
         **/
        bool add_schema_info(string const &schema_name);

        /**
         * 向 select 语句生成器告知某个 table 的信息
         *
         * e.g. 对于 select，假如当前数据库已经执行了 CREATE TABLE students(student_id INT);
         *      则可以调用 this->add_table_info("students", "main"); 来向生成器告知该 table 的存在。
         **/
        bool add_table_info(string const &table_name, string const &schema_name);

        /**
         * 向 select 语句生成器告知某个 column 的信息
         *
         * e.g. 对于 select，假如当前数据库已经执行了 CREATE TABLE students(student_id INT);
         *      则可以调用 this->add_table_info("students", "main"); 来向生成器告知该 table 的存在。
         **/
        bool add_col_info(string const &col_name, string const &col_type,
                          string const &table_name, string const &schema_name);

        bool add_binary_operator(string const &opt,
                                 string const &type_left,
                                 string const &type_right,
                                 string const &type_result);

        /**
         * add_function: 向 select 语句生成器告知某个在数据库中已存在的函数的信息
         *
         * func_name: 数据库内置或用户定义的函数的函数名
         * func_args_value_type：该函数所有参数的类型，每个参数的类型用一个 string 来表示。从第 1 个到最后 1 个，用 vector 存储
         * func_ret_value_type: 该函数的返回值类型，用 string 来表示
         *
         * return: true 表示添加函数成功，false 表示添加函数失败
         **/
        bool add_function(string const &func_name,
                          vector<string> const &func_args_value_type,
                          string const &func_ret_value_type);

        bool add_aggregate_function(string const &func_name,
                                    string const &func_arg_value_type,
                                    string const &func_ret_value_type);
    };
};

#endif