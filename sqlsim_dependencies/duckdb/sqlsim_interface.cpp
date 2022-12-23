#include "../../include/client.hh"
#include "../../include/sqlsim_utils.hh"
#include "../../include/utils.hh"
#include "../../include/metadata.hh"
#include "../../include/debug_helper.hh"
#include "duckdb.h"
#include <vector>
#include <iostream>
#include <string>
#include <cassert>
#include <algorithm>

struct duckdb_client {
    duckdb_database db;
    duckdb_connection con;
    duckdb_config config;
};

static vector<string> get_list_result(duckdb_connection con, string const & stmt) {

    vector<string> ret;

    duckdb_state state;
    duckdb_result result;

    state = duckdb_query(con, stmt.data(), &result);

    idx_t row_count = duckdb_row_count(&result);
    idx_t column_count = duckdb_column_count(&result);

    for (idx_t row = 0; row < row_count; ++row) {
        for (idx_t col = 0; col < column_count; ++col) {
            auto str_val = duckdb_value_varchar(&result, col, row);
            ret.push_back(str_val ? str_val : "");
            duckdb_free(str_val);
        }
    }

    duckdb_destroy_result(&result);

    return ret;
}


void get_master_info(duckdb_connection con, Metadata *result,
                     const string &type_str, const string &query_stmt) {
    
    auto res = get_list_result(con, query_stmt);

    for (const auto &name : res) {
        result->addMetadataRow(Metadata::npos, string_to_type(type_str),
                               string_to_name(name));
    }
}

vector<string> split_testcase_dynamic(
    void *client, const vector<string> &whole_testcase_statements,
    int timeout_ms) {

    duckdb_client * it = (duckdb_client *) client;

    assert(it != NULL);

    vector<string> result_stmt_vec;

    for (const auto &stmts : whole_testcase_statements) {
        vector<string> stmts_split_simple;
        split_statements_simple(stmts, stmts_split_simple);
        // result_stmt_vec.insert(result_stmt_vec.end(),
        //                        stmts_split_simple.begin(),
        //                        stmts_split_simple.end());

        // continue;

        for (size_t i = 0; i < stmts_split_simple.size(); ++i) {
            string stmt;

            for (size_t j = i; j < stmts_split_simple.size() && j - i < 10;
                 ++j) {
                
                stmt.append(stmts_split_simple[j]);

                duckdb_prepared_statement stmt_handler;
                duckdb_result result_handler;

                bool runnable =
                    (duckdb_prepare(it->con, stmt.data(), &stmt_handler)) ==
                    DuckDBSuccess;

                if (runnable) {

                    if (stmt.size() < 3) {
                        duckdb_destroy_prepare(&stmt_handler);
                        break;
                    }

                    result_stmt_vec.push_back(stmt);
                    duckdb_execute_prepared(stmt_handler, &result_handler);

                    i = j;

                    duckdb_destroy_result(&result_handler);
                    duckdb_destroy_prepare(&stmt_handler);
                    break;

                } else {

                    duckdb_destroy_prepare(&stmt_handler);
                    continue;
                }
            }
        }
    }

    return result_stmt_vec;
}

void get_db_status(void  * client, Metadata * result) {

    duckdb_client * it = (duckdb_client *) client;

    get_master_info(it->con, result, "view",
                    R"SQL(SELECT viewname FROM pg_catalog.pg_views
                          WHERE schemaname NOT IN ('pg_catalog', 'information_schema') AND
                          viewname NOT LIKE 'duckdb%' AND
                          viewname NOT LIKE 'sqlite%' AND
                          viewname NOT LIKE 'pragma%'
                          ORDER BY schemaname, viewname;)SQL");
    get_master_info(it->con, result, "index",
                    R"SQL(SELECT indexname
                          FROM pg_indexes
                          WHERE tablename NOT LIKE 'pg%';)SQL");
    get_master_info(it->con, result, "sequence", R"SQL(
        SELECT sequencename FROM pg_catalog.pg_sequences;
    )SQL");
    auto ret = get_list_result(it->con, R"SQL(
        SELECT column_name, data_type, table_name
        FROM INFORMATION_SCHEMA.COLUMNS;
    )SQL");

    for (int i = 0; i < (int)ret.size(); i += 3) {
        string table_name = ret[i + 2];

        result->addMetadataRow(Metadata::npos, string_to_type("table"),
                               string_to_name(table_name));
    }

    for (int i = 0; i < (int)ret.size(); i += 3) {
        string column_name = ret[i];
        string data_type = ret[i + 1];
        string table_name = ret[i + 2];

        result->addMetadataRow(string_to_name(table_name), string_to_type(data_type),
                               string_to_name(column_name));
    }
}