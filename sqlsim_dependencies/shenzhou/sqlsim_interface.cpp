#include "../../include/sqlsim_interface.hh"
#include "../../include/utils.hh"
#include <string>
#include <vector>
#include <stdbool.h>
#include <sql.h>
#include <sqlext.h>
#include <sqltypes.h>
#include <stdio.h>
#include <string.h>
#include <string>
#include <iostream>
#include "../../include/metadata.hh"
#include "../../include/sqlsim_utils.hh"
#include "../../include/utils.hh"
#include "../../include/debug_helper.hh"

using namespace std;

static void HandleDiagnosticRecord(SQLHANDLE hHandle, SQLSMALLINT hType,
                                   RETCODE RetCode,

                                   std::vector<std::string> &wsz_messages,
                                   std::vector<std::string> &wsz_states,
                                   std::vector<int> &i_errors) {
    SQLSMALLINT iRec = 0;
    SQLINTEGER  iError;
    SQLCHAR       wszMessage[1000];
    SQLCHAR       wszState[SQL_SQLSTATE_SIZE+1];

    if (RetCode == SQL_INVALID_HANDLE) {
        fprintf(stderr, "Invalid handle!\n");
        return;
    }

    while (SQLGetDiagRec(hType,
                         hHandle,
                         ++iRec,
                         wszState,
                         &iError,
                         wszMessage,
                         (SQLSMALLINT)(sizeof(wszMessage) / sizeof(SQLCHAR)),
                         (SQLSMALLINT *)NULL) == SQL_SUCCESS)
    {
        wsz_messages.push_back((char*) wszMessage);
        wsz_states.push_back((char*) wszState);
        i_errors.push_back(iError);
    }
}

static void PrintDiagnosticRecord(SQLHANDLE hHandle, SQLSMALLINT hType,
                                  RETCODE RetCode) {
    std::vector<std::string> wsz_messages;
    std::vector<std::string> wsz_states;
    std::vector<int> i_errors;

    HandleDiagnosticRecord(hHandle, hType, RetCode, wsz_messages, wsz_states,
                           i_errors);

    assert(wsz_messages.size() == wsz_states.size());
    assert(wsz_messages.size() == i_errors.size());

    for (int i = 0; i < (int)i_errors.size(); ++i) {
        fprintf(stderr, "[%5.5s] %s (%d)\n", wsz_states[i].data(),
                wsz_messages[i].data(), i_errors[i]);
    }
}

vector<string> split_testcase_dynamic(
    void *client, const vector<string> &whole_testcase_statements,
    int timeout_ms) {

    vector<string> result_stmt_vec;

    for (const auto & stmts : whole_testcase_statements) {

        vector<string> stmts_split_simple;

        split_statements_smart(stmts, stmts_split_simple);

        for (size_t i = 0; i < stmts_split_simple.size(); ++ i) {
            
            string stmt;

            for (size_t j = i;
                 j < stmts_split_simple.size() && j - i < 3;
                 ++j) {
                auto tmp = all_to_lower(stmts_split_simple[j]);
                if (tmp.find("schema") !=
                        string::npos ||
                    tmp.find("use") !=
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

                SQLHDBC hdbc1 = (SQLHDBC) client;
                SQLHSTMT hstmt1 = SQL_NULL_HSTMT;
                RETCODE retcode = SQLAllocHandle(SQL_HANDLE_STMT, hdbc1, &hstmt1);
                
                retcode = SQLPrepare(hstmt1, (SQLCHAR*) stmt.c_str(), SQL_NTS);

                // if (retcode != SQL_SUCCESS) {
                //     if (getenv("SQLSIM_DEBUG") != NULL) {
                //         fprintf(stderr, "[prepare error info]:");
                //         PrintDiagnosticRecord(hstmt1, SQL_HANDLE_STMT, retcode);
                //     }
                // }

                retcode = SQLExecute(hstmt1);

                if (retcode != SQL_SUCCESS) {
                    if (getenv("SQLSIM_DEBUG") != NULL) {
                        fprintf(stderr, "[execute error info]:");
                        PrintDiagnosticRecord(hstmt1, SQL_HANDLE_STMT, retcode);
                    }
                }

                // special handle:
                if (retcode != SQL_SUCCESS) {
                    vector<string> messages, states;
                    vector<int> ierrors;

                    HandleDiagnosticRecord(hstmt1, SQL_HANDLE_STMT, retcode,
                                           messages, states, ierrors);

                    for (auto message : messages) {
                        if (message.find("WARNING") != string::npos && message.find("compile error")) {
                            retcode = SQL_SUCCESS;
                        }
                    }
                }

                SQLFreeHandle(SQL_HANDLE_STMT, hstmt1);

                // auto prepare_ret = mysql_stmt_prepare(mysql_stmt, stmt.data(), stmt_length);

                // if (prepare_ret != 0) {
                //     SQLSIM_DEBUG_VAR(mysql_error(mysql));
                // }

                // mysql_stmt_close(mysql_stmt);

                if (retcode == SQL_SUCCESS) {

                    if (getenv("SQLSIM_DEBUG") != NULL) {
                        fprintf(stderr, "[split success]: %s\n", stmt.data());
                    }

                    // prepare successfully.

                    // SIZE < 3? consider it as an empty statement.

                    if (stmt.size() < 5) {
                        break;
                    }

                    // split here, and run this stmt.

                    result_stmt_vec.push_back(stmt);
                    i = j;

                    break;
                } else {
                    if (getenv("SQLSIM_DEBUG") != NULL) {
                        fprintf(stderr, "[split failed]: %s\n", stmt.data());
                    }
                }
            }
        }
    }

    // SQLSIM_DEBUG_VAR(result_stmt_vec);

    return result_stmt_vec;
}

std::vector<string> get_list_result(SQLHDBC hdbc1, string const &stmt) {
    SQLHSTMT hStmt = NULL;
    char string_liter[10][512];
    SQLLEN ret[10];

    SQLAllocHandle(SQL_HANDLE_STMT, hdbc1, &hStmt);

    for (int i = 1; i <= 3; ++i) {
        SQLBindCol(hStmt, i, SQL_C_CHAR, (SQLPOINTER)string_liter[i],
                   sizeof(string_liter[i]), &ret[i]);
    }

    if (SQLExecDirect(hStmt, (SQLCHAR *)stmt.c_str(), SQL_NTS) == SQL_ERROR) {
        return std::vector<string>();
    }

    SQLRETURN rc;

    std::vector<string> result;

    while ((rc = SQLFetch(hStmt)) != SQL_NO_DATA) {

        SQLSMALLINT row_count = 0;
        rc = SQLNumResultCols(hStmt, &row_count);

        if (rc != SQL_SUCCESS) {
            break;
        }

        for (int i = 1; i <= row_count; ++ i) {
            if (ret[i] > 0) {
                // fprintf(stderr, "ret[i] = %ld\n", ret[i]);
                result.push_back(std::string(string_liter[i], ret[i]));
            }
        }
    }

    return result;
}

void get_db_status(void * client, Metadata * result) {

    vector<string> string_vec;

    SQLHDBC hdbc1 = (SQLHDBC) client;

    string_vec = get_list_result(hdbc1, "select OID from sys_namespace WHERE NSPNAME='SHUIMU';");

    if (string_vec.size() == 0) {
        return ;
    }

    int namespace_oid = stoi(string_vec[0]);

    string_vec = get_list_result(
        hdbc1, "select RELNAME, OID from sys_class where RELKIND='r' and RELNAMESPACE='" +
                   std::to_string(namespace_oid) + "';");

    // all columns.

    for (int i = 0; i < (int) string_vec.size(); i += 2) {
        string table_name = string_vec[i];
        string table_oid = string_vec[i + 1];

        result->addMetadataRow(string_to_name(""), string_to_type("TABLE"), string_to_name(table_name));

        vector<string> sub_string_vec = get_list_result(
            hdbc1, (std::string) "select ATTNAME, ATTTYPID from sys_attribute where attrelid=" +
                       std::to_string(std::stoi(table_oid)) +
                       (" and attname <> "
                        "'ROWID' and attname <> 'SYSATTR_ROWVERSION';"));

        for (int j = 0; j < (int) sub_string_vec.size(); j += 2) {
            string colname = sub_string_vec[j];
            int type_id = std::stoi(sub_string_vec[j + 1]);

            vector<string> sub_sub_vec = get_list_result(hdbc1, "select TYPNAME from sys_type where oid=" + std::to_string(type_id));

            for (string const &x : sub_sub_vec) {
                // std::cerr << "type = " << type << std::endl;
                result->addMetadataRow(string_to_name(table_name),
                                       string_to_type(x),
                                       string_to_name(colname));
            }
        }

        vector<string> trigger_list = get_list_result(
            hdbc1,
            (std::string) "select tgname from sys_trigger where baseobjid=" +
                std::to_string(std::stoi(table_oid)));

        for (auto const &trigger_name : trigger_list) {
            result->addMetadataRow(string_to_name(""),
                                   string_to_type("trigger"),
                                   string_to_name(trigger_name));
        }
    }

    // all types.

    vector<string> type_names = get_list_result(
        hdbc1,
        (std::string) "select TYPNAME from sys_type WHERE TYPNAMESPACE=" +
            std::to_string(namespace_oid));

    for (auto const &type_name : type_names) {
        result->addMetadataRow(string_to_name(""),
                               string_to_type("type"), string_to_name(type_name));
    }

    auto index_names = get_list_result(
        hdbc1, "select RELNAME from sys_class where RELKIND='i' and RELNAMESPACE='" +
                   std::to_string(namespace_oid) + "';");

    for (auto const &index_name : index_names) {
        result->addMetadataRow(string_to_name(""),
                               string_to_type("index"), string_to_name(index_name));
    }
}