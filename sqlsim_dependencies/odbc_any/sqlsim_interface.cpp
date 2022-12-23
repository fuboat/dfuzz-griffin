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
#include "../../include/client_new.hh"

#define SQLSIM_METADATA_QUERY_STMT getenv("SQLSIM_METADATA_QUERY_STMT")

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

        for (const auto & stmt : stmts_split_simple) {
            auto tmp = all_to_lower(stmt);
            if (
                tmp.find("schema") != string::npos ||
                tmp.find("use") != string::npos ||
                tmp.find("database") != string::npos ||
                tmp.find("shutdown") != string::npos // ||
                // tmp.find("global") != string::npos || 
                // tmp.find("set") != string::npos
                ) {
                // ignore stmt: create database / drop database / use
                // database.

                continue;
            }

            run_one_statement_new(client, stmt);
            result_stmt_vec.push_back(stmt);
        }

        // for (size_t i = 0; i < stmts_split_simple.size(); ++ i) {
            
        //     string stmt;

        //     for (size_t j = i;
        //          j < stmts_split_simple.size() && j - i < 3;
        //          ++j) {
        //         auto tmp = all_to_lower(stmts_split_simple[j]);
        //         if (tmp.find("schema") !=
        //                 string::npos ||
        //             tmp.find("use") !=
        //                 string::npos ||
        //             tmp.find("database") !=
        //                 string::npos ||
        //             tmp.find("shutdown") !=
        //                 string::npos ||
        //             tmp.find("global") != string::npos)
        //         {
        //             // ignore stmt: create database / drop database / use
        //             // database.

        //             continue;
        //         }

        //         stmt.append(stmts_split_simple[j]);

        //         int stmt_length = stmt.length();

        //         if (stmt.length() > 0 && stmt.back() == ';') {
        //             -- stmt_length;
        //         }

        //         // auto mysql_stmt = mysql_stmt_init(mysql);

        //         SQLHDBC hdbc1 = (SQLHDBC) client;
        //         SQLHSTMT hstmt1 = SQL_NULL_HSTMT;
        //         RETCODE retcode = SQLAllocHandle(SQL_HANDLE_STMT, hdbc1, &hstmt1);
                
        //         retcode = SQLPrepare(hstmt1, (SQLCHAR*) stmt.c_str(), SQL_NTS);

        //         // if (retcode != SQL_SUCCESS) {
        //         //     if (getenv("SQLSIM_DEBUG") != NULL) {
        //         //         fprintf(stderr, "[prepare error info]:");
        //         //         PrintDiagnosticRecord(hstmt1, SQL_HANDLE_STMT, retcode);
        //         //     }
        //         // }

        //         retcode = SQLExecute(hstmt1);

        //         if (retcode != SQL_SUCCESS) {
        //             if (getenv("SQLSIM_DEBUG") != NULL) {
        //                 fprintf(stderr, "[execute error info]:");
        //                 PrintDiagnosticRecord(hstmt1, SQL_HANDLE_STMT, retcode);
        //             }
        //         }

        //         // special handle:
        //         if (retcode != SQL_SUCCESS) {
        //             vector<string> messages, states;
        //             vector<int> ierrors;

        //             HandleDiagnosticRecord(hstmt1, SQL_HANDLE_STMT, retcode,
        //                                    messages, states, ierrors);

        //             for (auto message : messages) {
        //                 if (message.find("WARNING") != string::npos && message.find("compile error")) {
        //                     retcode = SQL_SUCCESS;
        //                 }
        //             }
        //         }

        //         SQLFreeHandle(SQL_HANDLE_STMT, hstmt1);

        //         // auto prepare_ret = mysql_stmt_prepare(mysql_stmt, stmt.data(), stmt_length);

        //         // if (prepare_ret != 0) {
        //         //     SQLSIM_DEBUG_VAR(mysql_error(mysql));
        //         // }

        //         // mysql_stmt_close(mysql_stmt);

        //         if (retcode == SQL_SUCCESS) {

        //             if (getenv("SQLSIM_DEBUG") != NULL) {
        //                 fprintf(stderr, "[split success]: %s\n", stmt.data());
        //             }

        //             // prepare successfully.

        //             // SIZE < 3? consider it as an empty statement.

        //             if (stmt.size() < 5) {
        //                 break;
        //             }

        //             // split here, and run this stmt.

        //             result_stmt_vec.push_back(stmt);
        //             i = j;

        //             break;
        //         } else {
        //             if (getenv("SQLSIM_DEBUG") != NULL) {
        //                 fprintf(stderr, "[split failed]: %s\n", stmt.data());
        //             }
        //         }
        //     }
        // }
    }

    if (!reset_DBMS_level1(client)) {
        for(;;);
    }

    // SQLSIM_DEBUG_VAR(result_stmt_vec);

    return result_stmt_vec;
}

std::vector<string> get_list_result_with_errmsg(void * client, string const &stmt, string & errmsg) {
    SQLHDBC hdbc1 = client;
    SQLHSTMT hStmt = NULL;
    SQLRETURN rc;
    errmsg = "";

#define DATA_MAXLEN 512

    SQLAllocHandle(SQL_HANDLE_STMT, hdbc1, &hStmt);

    rc = SQLExecDirect(hStmt, (SQLCHAR *)stmt.c_str(), SQL_NTS);

    vector<string> messages, states;
    vector<int> ierrors;
    HandleDiagnosticRecord(hStmt, SQL_HANDLE_STMT, rc, messages, states,
                           ierrors);

    for (const auto &state : states) {
        errmsg += state + " * ";
    }

    for (const auto &ierror : ierrors) {
        errmsg += std::to_string(ierror) + " * ";
    }

    for (const auto &message : messages) {
        errmsg += message + " * ";
    }

    if (rc == SQL_ERROR) {
        return std::vector<string>();
    }
    
    SQLSMALLINT column_count = 0;

    rc = SQLNumResultCols(hStmt, &column_count);

    vector<char> string_liter_space((column_count + 1) * DATA_MAXLEN);
    vector<char *> string_liter(column_count + 1);
    vector<SQLLEN> ret(column_count + 1);

    for (int i = 1; i <= column_count; ++i) {
        string_liter[i] =
            string_liter_space.data() + (long)(i - 1) * DATA_MAXLEN;
    }

    for (int i = 1; i <= column_count; ++i) {
        SQLBindCol(hStmt, i, SQL_C_CHAR, (SQLPOINTER)string_liter[i],
                   DATA_MAXLEN, &ret[i]);
    }

    if (rc != SQL_SUCCESS && rc != SQL_SUCCESS_WITH_INFO) {
        return std::vector<string>();
    }

    std::vector<string> result;

    if (column_count == 0) {
        return std::vector<string>();
    }

    while ((rc = SQLFetch(hStmt)) != SQL_NO_DATA) {
        for (int i = 1; i <= column_count; ++i) {
            if (ret[i] >= 0) {
                result.push_back(std::string(string_liter[i], ret[i]));
            } else {
                result.push_back("");
            }
        }
    }

    return result;
}

std::vector<string> get_list_result(SQLHDBC hdbc1, string const &stmt) {
    string errmsg;
    return get_list_result_with_errmsg(hdbc1, stmt, errmsg);
}

void get_db_status(void * client, Metadata * result) {

    vector<string> string_vec;

    SQLHDBC hdbc1 = (SQLHDBC) client;

    string_vec = get_list_result(hdbc1, SQLSIM_METADATA_QUERY_STMT);

    // fprintf(stderr, "string_vec.size() = %d\n", (int) string_vec.size());

    // for (int i = 0; i < (int) string_vec.size(); ++ i) {
    //     fprintf(stderr, "%s ", string_vec[i].c_str());
    // }

    // fprintf(stderr, "\n");

    for (int i = 0; i + 3 <= (int)string_vec.size(); i += 3) {

        result->addMetadataRow(string_to_name(string_vec[i + 2]),
                               string_to_type(string_vec[i + 1]),
                               string_to_name(string_vec[i]));
    }
}