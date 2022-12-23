#include "../../include/sqlsim_interface.hh"
#include "taos.h"
#include "../../include/metadata.hh"
#include "../../include/utils.hh"

#include <vector>
#include <string>

void my_taos_execute_sql_query_with_result(
    TAOS *taos, std::string const &stmt, bool &is_success,
    std::string &error_info, int &num_of_column,
    std::vector<std::string> &result_in_list,
    std::vector<std::string> &result_col_names,
    std::vector<std::string> &result_col_data_types);

struct SQLresultInfoSet {
    bool is_success;
    std::string error_info;
    int num_of_column;

    std::vector<std::string> result_in_list;
    std::vector<std::string> result_col_names;
    std::vector<std::string> result_col_data_types;
};

void my_taos_execute_sql_query_with_result(TAOS *taos, std::string const &stmt,
                                           SQLresultInfoSet &result) {
    my_taos_execute_sql_query_with_result(
        taos, stmt, result.is_success, result.error_info, result.num_of_column,
        result.result_in_list, result.result_col_names,
        result.result_col_data_types);
}

void get_db_status(void * client, Metadata * result) {
    const char * get_all_tables = "select table_name from information_schema.ins_tables where db_name='TEST1' or db_name='test1' ;";
    TAOS * taos = client;
    SQLresultInfoSet result_info_set;

    my_taos_execute_sql_query_with_result(taos, std::string(get_all_tables), result_info_set);

    std::vector<std::string> table_names = std::move(result_info_set.result_in_list);

    for (const auto & table_name : table_names) {
        std::string query_the_table = "SELECT * FROM " + table_name + " LIMIT 1";
        SQLresultInfoSet sub_result;

        my_taos_execute_sql_query_with_result(taos, query_the_table, sub_result);

        result->addMetadataRow(string_to_name(""), string_to_type("TABLE"), string_to_name(table_name));

        assert(sub_result.result_col_names.size() == sub_result.result_col_data_types.size());

        for (int i = 0; i < (int) sub_result.result_col_names.size(); ++ i) {
            const auto & datatype = sub_result.result_col_data_types[i];
            const auto & colname = sub_result.result_col_names[i];

            result->addMetadataRow(string_to_name(table_name), string_to_type(datatype), string_to_name(colname));
        }
    }
}

std::vector<std::string> split_testcase_dynamic(
    void *client, std::vector<std::string> const &whole_testcase_statements,
    int timeout_ms) {
    std::vector<std::string> result;

    for (const auto & stmt : whole_testcase_statements) {
        std::vector<std::string> tmp;
        split_statements_smart(stmt, tmp);
        result.insert(result.end(), tmp.begin(), tmp.end());
    }

    return result;
}