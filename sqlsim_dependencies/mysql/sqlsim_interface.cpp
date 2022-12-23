#include "../../include/client_new.hh"
#include "../../include/utils.hh"
#include "../../include/client.hh"
#include "../../include/sqlsim_utils.hh"
#include "../../client_new/utils.hh"
#include "../../include/debug_helper.hh"
#include "mysql/mysql.h"

static vector<string> get_list_result(MYSQL * mysql, string const & stmt) {

    bool debug_mode = (getenv("SQLSIM_DEBUG") != NULL);

    if (debug_mode) {
        fprintf(stderr, "get_list_result: %s\n", stmt.c_str());
    }

    vector<string> result;

    if (mysql_real_query(mysql, stmt.data(), stmt.length()) != 0) {

        // query failed???

        debug_mode &&fprintf(stderr, "mysql error: %s\n", mysql_error(mysql));

        return result;
    }

    do {
        if (mysql_errno(mysql)) {
            debug_mode &&fprintf(stderr,
                                 "real_query or mysql_next_result failed: %s\n",
                                 mysql_error(mysql));

            break;
        }

        auto q_result = mysql_store_result(mysql);

        if (mysql_errno(mysql)) {
            debug_mode &&fprintf(stderr, "mysql_store_result failed: %s\n",
                                 mysql_error(mysql));

            break;
        }

        if (q_result) {
            // int tot_row = mysql_num_rows(q_result);
            int tot_field = mysql_num_fields(q_result);

            MYSQL_ROW row;

            while ((row = mysql_fetch_row(q_result))) {
                for (int i = 0; i < tot_field; ++i) {

                    debug_mode &&fprintf(stderr, "get data: %s\n", row[i]);

                    if (row[i] == NULL) {
                        result.push_back("");
                    } else {
                        result.push_back(row[i]);
                    }
                }
            }

            mysql_free_result(q_result);

            if (mysql_errno(mysql)) {
                debug_mode &&fprintf(stderr, "free result failed: %s\n",
                                     mysql_error(mysql));

                break;
            }
        }

    } while (mysql_next_result(mysql) == 0);

    debug_mode &&fprintf(stderr, "query end.\n");

    return result;
}

static string get_schema_name_stmt = R"SQL(select database();)SQL";
static string get_table_stmt = R"SQL(
    SELECT table_name, column_name, column_type
    FROM information_schema.columns 
    WHERE table_schema='%s';
)SQL";
static string get_constraint_stmt = R"SQL(
    select CONSTRAINT_NAME from information_schema.KEY_COLUMN_USAGE
    where table_schema='%s';
)SQL";
static string get_index_stmt = R"SQL(
    select INDEX_NAME from information_schema.STATISTICS
    where table_schema='%s';
)SQL";
static string get_trigger_stmt = R"SQL(
    select TRIGGER_NAME from information_schema.TRIGGERS
    where trigger_schema='%s';
)SQL";
static string get_event_stmt = R"SQL(
    select EVENT_NAME from information_schema.EVENTS
    where event_schema='%s';
)SQL";

// views can also be found in get_table_stmt.
// this query is no need.

// static string get_view_stmt = R"SQL(
//     select * from information_schema.VIEWS
//     where table_schema='%s'
// )SQL";

void get_db_status(void * client, Metadata * result) {
    // TODO

    MYSQL * mysql = (MYSQL *) client;

    // run mysql querys to get metadata.

    string dbname = get_list_result(mysql, get_schema_name_stmt).at(0);

    vector<string> cons_names =
        get_list_result(mysql, string_format(get_constraint_stmt, dbname.c_str()));

    vector<string> index_names =
        get_list_result(mysql, string_format(get_index_stmt, dbname.c_str()));

    vector<string> table_name_column_name_column_type_s =
        get_list_result(mysql, string_format(get_table_stmt, dbname.c_str()));

    vector<string> trigger_names =
        get_list_result(mysql, string_format(get_trigger_stmt, dbname.c_str()));
    
    vector<string> event_names =
        get_list_result(mysql, string_format(get_event_stmt, dbname.c_str()));
    
    // add these metadata to result.

    for (auto cons : cons_names) {

        if (cons == "PRIMARY") continue;

        result->addMetadataRow(string_to_name(""), string_to_type("cons"), string_to_name(cons));    
    }

    for (auto index : index_names) {

        if (index == "PRIMARY") continue;

        result->addMetadataRow(string_to_name(""), string_to_type("index"), string_to_name(index));
    }

    for (auto trigger : trigger_names) {
        result->addMetadataRow(string_to_name(""), string_to_type("trigger"), string_to_name(trigger));
    }

    for (auto event : event_names) {
        result->addMetadataRow(string_to_name(""), string_to_type("event"), string_to_name(event));
    }

    for (int i = 0; i < (int)table_name_column_name_column_type_s.size();
         i += 3) {
        string table = table_name_column_name_column_type_s[i];
        result->addMetadataRow(string_to_name(""), string_to_type("table"),
                               string_to_name(table));
    }

    for (int i = 0; i < (int)table_name_column_name_column_type_s.size();
         i += 3) {
        string table = table_name_column_name_column_type_s[i];
        string column = table_name_column_name_column_type_s[i + 1];
        string type = table_name_column_name_column_type_s[i + 2];

        result->addMetadataRow(string_to_name(table), string_to_type(type),
                               string_to_name(column));
    }
}

#define MAX_SEMICOLON_COUNT 10

std::vector<std::string>
split_testcase_dynamic(void *client, std::vector<std::string> const &whole_testcase_statements,
                       int timeout_ms) {

    SQLSIM_DEBUG_VAR(whole_testcase_statements);

    MYSQL * mysql = (MYSQL*) client;

    vector<string> result_stmt_vec;

    for (const auto & stmts : whole_testcase_statements) {

        vector<string> stmts_split_simple;

        split_statements_simple(stmts, stmts_split_simple);

        for (size_t i = 0; i < stmts_split_simple.size(); ++ i) {
            
            string stmt;

            for (size_t j = i;
                 j < stmts_split_simple.size() && j - i < MAX_SEMICOLON_COUNT;
                 ++j) {
                auto tmp = all_to_lower(stmts_split_simple[j]);
                if (tmp.find("use") !=
                        string::npos ||
                    tmp.find("database") !=
                        string::npos ||
                    tmp.find("shutdown") !=
                        string::npos ||
                    tmp.find("global") != string::npos)
                {
                    // ignore stmt: create database / drop database / use
                    // database.

                    continue;
                }

                stmt.append(stmts_split_simple[j]);

                int stmt_length = stmt.length();

                if (stmt.length() > 0 && stmt.back() == ';') {
                    -- stmt_length;
                }

                // auto mysql_stmt = mysql_stmt_init(mysql);

                SQLSIM_DEBUG_VAR(string(stmt.data(), stmt_length));

                auto ret = mysql_real_query(mysql, stmt.data(), stmt_length);

                do {
                    auto q_result = mysql_store_result(mysql);
                    if (q_result) mysql_free_result(q_result);
                } while (mysql_next_result(mysql) == 0);

                // auto prepare_ret = mysql_stmt_prepare(mysql_stmt, stmt.data(), stmt_length);

                // if (prepare_ret != 0) {
                //     SQLSIM_DEBUG_VAR(mysql_error(mysql));
                // }

                // mysql_stmt_close(mysql_stmt);

                if (ret == 0) {
                    // prepare successfully.

                    // SIZE < 3? consider it as an empty statement.

                    if (stmt.size() < 3) {
                        break;
                    }

                    // split here, and run this stmt.

                    result_stmt_vec.push_back(stmt);
                    i = j;

                    break;
                }
            }
        }
    }

    SQLSIM_DEBUG_VAR(result_stmt_vec);

    return result_stmt_vec;
}