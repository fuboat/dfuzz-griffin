#define SQLSIM_EXPORT_STMT getenv("SQLSIM_EXPORT_STMT")
#define SQLSIM_DEBUG_LEVEL getenv("SQLSIM_DEBUG_LEVEL")
#define SQLSIM_POSTGRES_URI getenv("SQLSIM_POSTGRES_URI")

#include "../include/utils_odbc.hh"

#include <fcntl.h>
#include <sql.h>
#include <sqlext.h>
#include <sqltypes.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

#include <boost/algorithm/string.hpp>
#include <boost/xpressive/xpressive.hpp>
#include <cassert>
#include <chrono>
#include <iostream>
#include <memory>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include <dlfcn.h>

#include "../include/debug_helper.hh"
#include "../include/file_utils.hh"
#include "../include/ini_utils.hh"
#include "../include/logging_output.hh"
#include "../include/metadata.hh"
#include "../include/sqlsim_interface.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/stmt_generator.hh"
#include "../include/testcase_renamer.hh"
#include "../include/utils.hh"
#include "../include/utils_ini_v2.hh"
#include "../include/utils_string.hh"

namespace UtilsODBC {

using namespace std;

static std::vector<string> get_list_result(SQLHDBC hdbc1, string const &stmt,
                                           bool ignore_result = false);
static void get_odbc_db_status(void *client, Metadata *result,
                               string const &meta_query_str);
static void HandleDiagnosticRecord(SQLHANDLE hHandle, SQLSMALLINT hType,
                                   RETCODE RetCode,
                                   std::vector<std::string> &wsz_messages,
                                   std::vector<std::string> &wsz_states,
                                   std::vector<int> &i_errors);
static void PrintDiagnosticRecord(SQLHANDLE hHandle, SQLSMALLINT hType,
                                  RETCODE RetCode);
static std::vector<std::string> get_list_result_with_errmsg(
    void *client, std::string const &stmt, std::string &errmsg,
    bool ignore_result = false);
static std::vector<std::string> get_list_result_with_errmsg(
    void *client, std::string const &stmt, std::string &errmsg,
    int &column_count, bool ignore_result = false);
static std::vector<string> get_list_result_with_listederrmsg(
    void *client, string const &stmt, std::vector<string> &states,
    std::vector<string> &errmsgs, std::vector<int> &ierrors,
    int &column_count_ref, bool ignore_result = false);
// static void run_testcase(void *client,
//                          vector<string> const &testcase_stmts_orig);

#define TRYODBC(h, ht, x)                                          \
    {                                                              \
        RETCODE rc = x;                                            \
        if (rc != SQL_SUCCESS) {                                   \
            PrintDiagnosticRecord(h, ht, rc);                      \
            throw SQLMixRuntimeException("ODBC interface failed"); \
        }                                                          \
    }

void init_shell_manager(string const &dsn_name, UtilsODBC::ShellManager &shell,
                        bool interactive_with_stdin) {
    auto dsn = dsn_name;

    auto config_map = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH))
                          .get_sub_map_by_prefix(dsn + ".");

    init_shell_manager(config_map, shell, interactive_with_stdin);
}

void init_shell_manager_with_args(string const &dsn_name,
                                  UtilsODBC::ShellManager &shell,
                                  bool interactive_with_stdin,
                                  vector<string> const &argvs) {
    auto dsn = dsn_name;
    auto ini_parser = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH));
    for (int i = 1; i <= argvs.size(); ++i) {
        ini_parser.replace_substr_in_values("$" + std::to_string(i),
                                            argvs[i - 1]);
    }
    auto config_map = ini_parser.get_sub_map_by_prefix(dsn + ".");

    init_shell_manager(config_map, shell, interactive_with_stdin);
}

OdbcInitResult init_shell_manager_v2(string const &dsn_name,
                                     UtilsODBC::ShellManager &shell,
                                     bool interactive_with_stdin) {
    OdbcInitResult result;
    result.config_map = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH))
                            .get_sub_map_by_prefix(dsn_name + ".");
    init_shell_manager(result.config_map, shell, interactive_with_stdin);
    return result;
}

void init_shell_manager_with_id(string const &dsn_name,
                                UtilsODBC::ShellManager &shell, int id,
                                bool interactive_with_stdin) {
    auto config_map = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH))
                          .get_sub_map_by_prefix(dsn_name + ".");
    init_shell_manager_with_id(config_map, shell, id, interactive_with_stdin);
}

void init_shell_manager_with_id(UtilsConfigMap::ConfigMap const &config_map,
                                UtilsODBC::ShellManager &shell, int id,
                                bool interactive_with_stdin) {
    auto config_map_converted =
        UtilsConfigMap::convert_config_map_with_id(config_map, id);
    init_shell_manager(config_map_converted, shell, interactive_with_stdin);
}

void init_shell_manager(UtilsConfigMap::ConfigMap const &config_map,
                        UtilsODBC::ShellManager &shell,
                        bool interactive_with_stdin) {
    auto config_map_low = config_map;

    string odbc_str;
    bool is_first = true;
    auto reserve_keyword = {
        "MetaQuery",          "ResetStmts",         "ResetStmtSpliter",
        "BlackList",          "WhiteList",          "ResetReconnMode",
        "ErrMsgMiningRule",   "ResetProxy",         "ResetStmtSpliterCheck",
        "ResetStmtsCheck",    "ResetScriptLevel1",  "ResetScriptLevel2",
        "ResetScriptLevel3",  "ResetScriptLevel4",  "ResetTimeoutLevel1",
        "ResetTimeoutLevel2", "ResetTimeoutLevel3", "ResetTimeoutLevel4",
        "PortToCheck",        "ResetStmtsCmd",      "ResetPluginDSO",
        "ResetWhenCreate"};

    for (const auto &p : config_map_low) {
        LOG_(2) << string(p.first) << "=" << p.second << endl;

        bool is_reserve_keyword = false;

        for (auto const &key : reserve_keyword) {
            if (UtilsConfigMap::CaseInsensitiveString(p.first) ==
                UtilsConfigMap::CaseInsensitiveString(key)) {
                is_reserve_keyword = true;
                break;
            }
        }

        if (!is_reserve_keyword) {
            odbc_str += (is_first ? is_first = false, "" : ";") +
                        string(p.first) + "=" + p.second;
        }
    }

    string meta_query = config_map_low["MetaQuery"];
    string reset_stmts = config_map_low["ResetStmts"];
    string reset_stmt_spliter = config_map_low["ResetStmtSpliter"];
    string black_list = config_map_low["BlackList"];
    string white_list = config_map_low["WhiteList"];
    string errmsg_mining_rule = config_map_low["ErrMsgMiningRule"];
    string reset_proxy = config_map_low["ResetProxy"];
    bool reconnect_when_reset = (config_map_low["ResetReconnMode"].size() > 0);

    string reset_stmts_with_check = config_map_low["ResetStmtsCheck"];
    string reset_stmts_with_cmd = config_map_low["ResetStmtsCmd"];
    string reset_stmt_spliter_with_check =
        config_map_low["ResetStmtSpliterCheck"];
    string reset_plugin_DSO = config_map_low["ResetPluginDSO"];
    bool reset_when_create = config_map_low["ResetWhenCreate"].size() > 0;

    boost::xpressive::sregex errmsg_mining_rule_regex =
        boost::xpressive::sregex(
            boost::xpressive::sregex::compile(errmsg_mining_rule));

    vector<string> reset_stmt_vector;
    boost::split(reset_stmt_vector, reset_stmts,
                 boost::is_any_of(reset_stmt_spliter));

    vector<std::tuple<std::string, bool> > reset_stmts_with_if_check;

    {
        vector<string> reset_stmts_with_check_st1;
        boost::split(reset_stmts_with_check_st1, reset_stmts_with_check,
                     boost::is_any_of(reset_stmt_spliter));
        for (const auto &stmts : reset_stmts_with_check_st1) {
            vector<string> stmt_vector;
            boost::split(stmt_vector, stmts,
                         boost::is_any_of(reset_stmt_spliter_with_check));
            for (int i = 0; i < (int)stmt_vector.size() - 1; ++i) {
                reset_stmts_with_if_check.push_back(
                    std::make_tuple(stmt_vector[i], true));
            }
            if (stmt_vector.size() > 0) {
                reset_stmts_with_if_check.push_back(
                    std::make_tuple(*stmt_vector.rbegin(), false));
            }
        }
    }

    LOG_(2) << "ResetStmtVector With Check=";
    for (const auto &s_b_tuple : reset_stmts_with_if_check) {
        LOG_(2) << "(" << std::get<0>(s_b_tuple) << ","
                << std::get<1>(s_b_tuple) << "),";
    }
    LOG_(2) << std::endl;
    LOG_(2) << "ResetStmtVector=" << get_debug_for_container(reset_stmt_vector)
            << endl;
    LOG_(2) << "BlackList=" << black_list << endl;
    LOG_(2) << "WhiteList=" << white_list << endl;

    if (!reset_proxy.empty()) {
        shell.proxy_client = std::shared_ptr<ShellManager>(new ShellManager);
        init_shell_manager(reset_proxy, *shell.proxy_client.get(), false);
        shell.proxy_client->reset_db();
    }

    shell.errmsg_mining_rule = errmsg_mining_rule;
    if (errmsg_mining_rule != "") {
        shell.errmsg_mining_rule_regex = errmsg_mining_rule_regex;
    }

    ShellManager::InitConfig init_config;

    init_config.odbc_conn_str = odbc_str;
    init_config.metaquery = meta_query;
    init_config.reset_stmt_vector = reset_stmt_vector;
    init_config.reset_stmt_with_if_check_enable_vactor =
        reset_stmts_with_if_check;
    init_config.reset_stmts_with_cmd = reset_stmts_with_cmd;
    init_config.reset_plugin_DSO = reset_plugin_DSO;
    init_config.stmt_execution_blacklist = black_list;
    init_config.stmt_execution_whitelist = white_list;
    init_config.reconnect_when_reset = reconnect_when_reset;
    init_config.interactive_with_stdin = interactive_with_stdin;
    init_config.reset_db_fast_mode = false;
    init_config.rename_case_mode = false;
    init_config.reset_when_create = reset_when_create;
    init_config.config_map = config_map;

    shell.exec(init_config);
}

SQLHENV OdbcSingleton::get_henv() { return henv; }

OdbcSingleton &OdbcSingleton::GetInstance() {
    static OdbcSingleton *singleton = new OdbcSingleton();
    return *singleton;
}

OdbcSingleton::OdbcSingleton() {
    SQLAllocHandle(SQL_HANDLE_ENV, NULL, &henv);
    SQLSetEnvAttr(henv, SQL_ATTR_ODBC_VERSION, (SQLPOINTER)SQL_OV_ODBC3,
                  SQL_IS_INTEGER);
}

OdbcSingleton::~OdbcSingleton() { SQLFreeHandle(SQL_HANDLE_ENV, henv); }

#define SHELL_RED "\033[1;31m"
#define SHELL_GREEN "\033[1;32m"
#define SHELL_RESET "\033[0m"

OdbcClient::OdbcClient(std::string const &conn) {
    static const int MAXBUFLEN = 8192;
    SQLSMALLINT cbConnStrOut = 0;
    SQLCHAR ConnStrOut[MAXBUFLEN];

#ifdef SQLSIM_CLIENT_SUPPORT_CROSS_THREAD
    SQLAllocHandle(SQL_HANDLE_DBC, OdbcSingleton::GetInstance().get_henv(),
                   &hdbc);
#else
    SQLAllocHandle(SQL_HANDLE_ENV, NULL, &henv);
    SQLSetEnvAttr(henv, SQL_ATTR_ODBC_VERSION, (SQLPOINTER)SQL_OV_ODBC3,
                  SQL_IS_INTEGER);
    SQLAllocHandle(SQL_HANDLE_DBC, henv, &hdbc);
#endif

    RETCODE retcode = SQLDriverConnect(
        hdbc, NULL, (SQLCHAR *)conn.c_str(), SQL_NTS, (SQLCHAR *)ConnStrOut,
        MAXBUFLEN, &cbConnStrOut, SQL_DRIVER_NOPROMPT);

    if (retcode != SQL_SUCCESS && retcode != SQL_SUCCESS_WITH_INFO) {
        PrintDiagnosticRecord(hdbc, SQL_HANDLE_DBC, retcode);
        SQLFreeHandle(SQL_HANDLE_DBC, hdbc);
        throw std::runtime_error("");
    }
}

void OdbcClient::execute_stmt(string const &stmt_orig, string &errmsg,
                              vector<string> &query_result,
                              boost::xpressive::sregex *blacklist,
                              boost::xpressive::sregex *whitelist,
                              bool ignore_result) {
    
    string stmt = stmt_orig;

    errmsg.clear();
    query_result.clear();

    // TODO: length limit?
    // if (stmt.length() > 1000) {
    //     LOG_(4) << SHELL_RED "ignored due to too long length." SHELL_RESET
    //             << endl;
    //     return;
    // }

    if (blacklist != NULL && boost::xpressive::regex_search(stmt, *blacklist)) {
        // ignore stmt matching blacklist.
        // LOG_(4) << SHELL_RED "ignored due to BLACK LIST." SHELL_RESET <<
        // endl; return;
        stmt = boost::xpressive::regex_replace(stmt, *blacklist, " ");
        LOG_(4) << SHELL_RED "modify due to BLACK LIST: " SHELL_RESET
                << UtilsString::string_to_one_line(stmt) << endl;
    }

    if (whitelist != NULL &&
        !boost::xpressive::regex_search(stmt, *whitelist)) {
        // ignore stmt not matching whitelist.
        LOG_(4) << SHELL_RED "ignored due to WHITE LIST." SHELL_RESET << endl;
        return;
    }

    int column_count;
    query_result = get_list_result_with_errmsg(hdbc, stmt, errmsg, column_count,
                                               ignore_result);

    if (!errmsg.empty()) {
        LOG_(4) << SHELL_RED "[ERROR MESSAGE]" SHELL_RESET << " " << errmsg
                << endl;
    }

    if (!query_result.empty()) {
        LOG_(4) << SHELL_GREEN "[QUERY RESULT]" SHELL_RESET << endl;
        for (int i = 0; i + column_count <= (int)query_result.size();
             i += column_count) {
            LOG_(4) << "(";
            for (int j = i; j < i + column_count; ++j) {
                LOG_(4) << query_result[j]
                        << (j + 1 < i + column_count ? "," : ")\n");
            }
        }
    } else {
        LOG_(4) << "EMPTY result." << endl;
    }
}

void OdbcClient::execute_stmt(
    string const &stmt_orig, std::vector<string> &errmsgs,
    std::vector<string> &states, std::vector<int> &ierrors,
    vector<string> &query_result, boost::xpressive::sregex *blacklist,
    boost::xpressive::sregex *whitelist, bool ignore_result) {
    string stmt = stmt_orig;

    errmsgs.clear();
    states.clear();
    ierrors.clear();
    query_result.clear();

    if (blacklist != NULL && boost::xpressive::regex_search(stmt, *blacklist)) {
        // ignore stmt matching blacklist.
        stmt = boost::xpressive::regex_replace(stmt, *blacklist, " ");
        LOG_(4) << SHELL_RED "modify due to BLACK LIST: " SHELL_RESET
                << UtilsString::string_to_one_line(stmt) << endl;
    }

    if (whitelist != NULL &&
        !boost::xpressive::regex_search(stmt, *whitelist)) {
        // ignore stmt not matching whitelist.
        LOG_(4) << SHELL_RED "ignored due to WHITE LIST." SHELL_RESET << endl;
        return;
    }

    int column_count;
    query_result = get_list_result_with_listederrmsg(
        hdbc, stmt, states, errmsgs, ierrors, column_count, ignore_result);
}

void OdbcClient::get_metadata_status(Metadata &metadata,
                                     string const &meta_query_str) {
    metadata.clear();
    get_odbc_db_status(hdbc, &metadata, meta_query_str);
    LOG_(6) << metadata << std::endl;
}

OdbcClient::~OdbcClient() noexcept(false) {
    LOG_(4) << "[ODBC Client] odbc client dealloc." << endl;
    SQLDisconnect(hdbc);
    TRYODBC(hdbc, SQL_HANDLE_DBC, SQLFreeHandle(SQL_HANDLE_DBC, hdbc));

#ifndef SQLSIM_CLIENT_SUPPORT_CROSS_THREAD
    TRYODBC(hdbc, SQL_HANDLE_ENV, SQLFreeHandle(SQL_HANDLE_ENV, henv));
#endif
}

OdbcClientWithTimer::OdbcClientWithTimer(std::string const &conn)
    : OdbcClient(conn) {}

void OdbcClientWithTimer::execute_stmt(std::string const &stmt,
                                       std::string &errmsg,
                                       std::vector<std::string> &query_result,
                                       boost::xpressive::sregex *blacklist,
                                       boost::xpressive::sregex *whitelist,
                                       bool ignore_result) {
    auto start = std::chrono::high_resolution_clock::now();
    OdbcClient::execute_stmt(stmt, errmsg, query_result, blacklist, whitelist,
                             ignore_result);
    auto end = std::chrono::high_resolution_clock::now();
    std::chrono::duration<double, std::micro> tm = end - start;
    double cost_ms = tm.count() / 1000.0;
    LOG_(5) << "time cost = " << cost_ms << " ms" << endl;
}

void OdbcClientWithTimer::get_metadata_status(
    Metadata &metadata, std::string const &meta_query_str) {
    OdbcClient::get_metadata_status(metadata, meta_query_str);
    LOG_(6) << metadata << std::endl;
}

OdbcClientWithTimer::~OdbcClientWithTimer() {}

SQLMixLogicErrorException::SQLMixLogicErrorException(const string &msg)
    : m_msg(msg) {}

const char *SQLMixLogicErrorException::what() const throw() {
    return m_msg.c_str();
}

SQLMixRuntimeException::SQLMixRuntimeException(const string &msg)
    : m_msg(msg) {}

const char *SQLMixRuntimeException::what() const throw() {
    return m_msg.c_str();
}

void ShellManager::exe_with_result(std::string const &line, std::string &errmsg,
                                   std::vector<std::string> &query_result,
                                   bool ignore_result) {
    LOG_(2) << SHELL_GREEN "[execute] " SHELL_RESET
            << UtilsString::string_to_one_line(line) << endl;

    if (client == NULL) {
        report_client_unavaliable();
    } else {
        client->execute_stmt(line, errmsg, query_result, blacklist_regex.get(),
                             whitelist_regex.get(), ignore_result);

        if (errmsg.empty()) {
            LOG_(1) << SHELL_GREEN "[execute SUCCESS]" SHELL_RESET
                    << "Execution success." << endl;
        } else {
            LOG_(1) << SHELL_RED "[execute ERROR]" SHELL_RESET << errmsg
                    << endl;
        }
    }
}

void ShellManager::exe(string const &line) {
    string errmsg;
    vector<string> query_result;

    exe_with_result(line, errmsg, query_result);
}

void ShellManager::m_conn(string line) {
    string conn = boost::algorithm::trim_copy(line);
    client = shared_ptr<OdbcClient>(new OdbcClientWithTimer(conn));
    LOG_(1) << SHELL_GREEN "[SUCCESS]" SHELL_RESET << "Connection was built."
            << endl;
}

void ShellManager::cmd_exe() {
    string line;
    getline(cin, line);
    exe(line);
}

void ShellManager::cmd_export_metadata() {}

void ShellManager::cmd_import_metadata() {}

void ShellManager::cmd_print_stored_metadata() {}

void ShellManager::cmd_query_stmt_metadata() {}

void ShellManager::cmd_conn() {
    string line;
    getline(cin, line);
    m_conn(line);
}

void ShellManager::cmd_meta() {
    if (client == NULL) {
        report_client_unavaliable();
    } else {
        Metadata cur;
        get_metadata(cur);
        LOG_(6) << cur << std::endl;
        LOG_(0) << cur.to_string() << endl;
    }
}

void ShellManager::cmd_trim() {
    string file_abs_path;
    getline(cin, file_abs_path);
    trim_sql_file(file_abs_path);
}

bool ShellManager::reset_db_with_success_check() {

    if (reset_plugin_DSO.reset_dbms != NULL) {
        return reset_plugin_DSO.reset_dbms(this);
    }
    if (proxy_client.get() != NULL) {
        this->client = NULL;
        bool is_success = proxy_client->reset_db_with_success_check();
        if (!is_success) {
            return false;
        }
        m_conn(m_odbc_conn_str);
        return true;
    }

    if (reset_stmts_with_cmd != "") {
        LOG_(1) << SHELL_GREEN "[SCRIPT cmd] reset stmts with cmd: " SHELL_RESET
                << reset_stmts_with_cmd << std::endl;
        auto start = std::chrono::high_resolution_clock::now();
        my_system(reset_stmts_with_cmd.c_str());
        auto end = std::chrono::high_resolution_clock::now();
        std::chrono::duration<double, std::micro> tm = end - start;
        double cost_ms = tm.count() / 1000.0;
        LOG_(5) << "time cost = " << cost_ms << " ms" << endl;
    }

    if (m_reconnect_when_reset) {
        auto start = std::chrono::high_resolution_clock::now();
        m_conn(m_odbc_conn_str);
        auto end = std::chrono::high_resolution_clock::now();
        std::chrono::duration<double, std::micro> tm = end - start;
        double cost_ms = tm.count() / 1000.0;
        LOG_(5) << "time cost = " << cost_ms << " ms" << endl;
    }

    if (m_reset_db_fast_mode) {
        cmd_clean();
    } else {
        for (auto const &stmt : reset_stmt_vector) {
            if (stmt.empty()) continue;
            string errmsg;
            vector<string> result;
            LOG_(4) << SHELL_GREEN "[execute]" SHELL_RESET
                    << UtilsString::string_to_one_line(stmt) << endl;
            client->execute_stmt(stmt, errmsg, result);
        }

        for (auto const &stmt_and_check :
             reset_stmt_with_if_check_enable_vector) {
            std::string const &stmt = std::get<0>(stmt_and_check);
            bool const &if_check = std::get<1>(stmt_and_check);
            if (stmt.empty() && !if_check) continue;
            string errmsg;
            vector<string> result;
            LOG_(4) << SHELL_GREEN "[execute]" SHELL_RESET
                    << UtilsString::string_to_one_line(stmt) << endl;
            client->execute_stmt(stmt, errmsg, result);

            if (if_check && errmsg != "") {
                return false;
            }
        }
    }

    return true;
}

void ShellManager::reset_db() { reset_db_with_success_check(); }

// static bool metadata_contain_name(Metadata const& m, string const& name) {
//     auto lft = m.rows_1name_2type_3parent_name.lower_bound(
//         Metadata::MetadataRow(Metadata::name_token_min,
//                               Metadata::type_token_min, string_to_name(name,
//                               false)));
//     auto rht = m.rows_1name_2type_3parent_name.lower_bound(
//         Metadata::MetadataRow(Metadata::name_token_max,
//                               Metadata::type_token_max, string_to_name(name,
//                               false)));

//     if (lft != rht) {
//         // contain name.
//         return true;
//     } else {
//         // not contain.
//         return false;
//     }
// }

void ShellManager::get_metadata(Metadata & cur) {
    if (reset_plugin_DSO.get_metadata != NULL) {
        reset_plugin_DSO.get_metadata(this, cur);
    } else {
        this->client->get_metadata_status(cur, metaquery);
    }
}

static bool find_metadata_row_by_name(Metadata const &m, string const &name,
                                      Metadata::MetadataRow &result) {
    auto lft =
        m.rows_1name_2type_3parent_name.lower_bound(Metadata::MetadataRow(
            Metadata::name_token_min, Metadata::type_token_min,
            string_to_name(name, false)));
    auto rht =
        m.rows_1name_2type_3parent_name.lower_bound(Metadata::MetadataRow(
            Metadata::name_token_max, Metadata::type_token_max,
            string_to_name(name, false)));

    if (lft != rht) {
        // contain name.
        result = *lft;
        return true;
    } else {
        // not contain.
        return false;
    }
}

void ShellManager::exe_testcase_metadata_v3(
    string const &content, vector<string> &stmt_lowtk_uppkw_vec,
    vector<Metadata> &adds, vector<Metadata> &dels, vector<Metadata> &uses) {}

void ShellManager::exe_testcase_metadata_v4(string const &content,
                                            vector<string> &stmts,
                                            vector<Metadata> &adds,
                                            vector<Metadata> &dels,
                                            vector<Metadata> &uses) {
    stmts.clear();
    adds.clear();
    dels.clear();
    uses.clear();

    split_statements_smart(content, stmts);

    INIT_QUIET_AS();
    QUIET_AS(4);

    reset_db();

    RESET_QUIET_AS();

    vector<Metadata> metadata_prev;
    vector<bool> is_stmt_succ;

    metadata_prev.push_back(Metadata());
    get_metadata(metadata_prev.back());

    for (const auto &stmt : stmts) {
        INIT_QUIET_AS();
        QUIET_AS(4);

        string errmsg;
        vector<string> query_result;
        metadata_prev.push_back(Metadata());
        this->exe_with_result(stmt, errmsg, query_result, false);
        get_metadata(metadata_prev.back());

        RESET_QUIET_AS();
    }

    analysis_testcase_used(stmts, metadata_prev, adds, dels, uses);
}

void ShellManager::exe_testcase_metadata_v4_1(string const &content,
                                              vector<string> &stmts,
                                              vector<Metadata> &adds,
                                              vector<Metadata> &dels,
                                              vector<Metadata> &uses) {
    stmts.clear();
    adds.clear();
    dels.clear();
    uses.clear();

    split_statements_smart(content, stmts);

    INIT_QUIET_AS();
    QUIET_AS(4);

    reset_db();

    RESET_QUIET_AS();

    vector<Metadata> metadata_prev;
    vector<string> stmts_succ;

    metadata_prev.push_back(Metadata());
    get_metadata(metadata_prev.back());

    for (const auto &stmt : stmts) {
        INIT_QUIET_AS();
        QUIET_AS(4);

        string errmsg;
        vector<string> query_result;
        this->exe_with_result(stmt, errmsg, query_result, false);

        if (errmsg == "") {
            stmts_succ.push_back(stmt);
            metadata_prev.push_back(Metadata());
            get_metadata(metadata_prev.back());
        }

        RESET_QUIET_AS();
    }

    analysis_testcase_used(stmts_succ, metadata_prev, adds, dels, uses);
    stmts = stmts_succ;

    assert(stmts.size() == adds.size());
    assert(stmts.size() == dels.size());
    assert(stmts.size() == uses.size());
}

void ShellManager::exe_testcase_metadata_v5(string const &content,
                                            vector<string> &stmts,
                                            vector<Metadata> &adds,
                                            vector<Metadata> &dels,
                                            vector<Metadata> &uses) {
    std::vector<string> stmts_succ_only;

    split_statements_smart(content, stmts);

    INIT_QUIET_AS();
    QUIET_AS(4);

    reset_db();

    RESET_QUIET_AS();

    for (const auto &stmt : stmts) {
        INIT_QUIET_AS();
        QUIET_AS(4);

        string errmsg;
        vector<string> query_result;
        this->exe_with_result(stmt, errmsg, query_result, false);

        if (errmsg == "") {
            stmts_succ_only.push_back(stmt);
        }

        RESET_QUIET_AS();
    }

    string content_succ_only = concat_string(stmts_succ_only);

    exe_testcase_metadata_v4(content_succ_only, stmts, adds, dels, uses);
}

void ShellManager::exe_testcase_metadata_persistence_v4(string const &content) {
    std::vector<std::string> stmts;
    std::vector<Metadata> adds, dels, uses;

    exe_testcase_metadata_v4(content, stmts, adds, dels, uses);

    if (store.get() == NULL) {

        store = std::make_shared<MetadataPersistentStorage>();
        auto pg_uri = SQLSIM_POSTGRES_URI;
        if (pg_uri != NULL) {
            auto init_ret = store->init(pg_uri);            
        }

        std::cerr << "pg_uri = " << pg_uri << std::endl;
    }

    store->insert_testcase_info(content,
                                std::make_tuple(stmts, adds, dels, uses));
}

void ShellManager::exe_testcase_metadata_persistence_v2(string const &content) {

}

void ShellManager::exe_testcase_metadata_persistence(string const &content) {}

void ShellManager::exe_testcase(
    string const &content,
    std::function<void(const std::string &)> const &msg_handler) {
    vector<string> stmts;

    split_statements_smart(content, stmts);

    static const int TESTCASE_REPEAT_TIMES = 2;

    Metadata cur;
    string errmsg;
    vector<string> errmsgs_v[TESTCASE_REPEAT_TIMES];
    vector<vector<string> > results_v[TESTCASE_REPEAT_TIMES];
    vector<string> testcase_stmts_renamed_v[TESTCASE_REPEAT_TIMES];

    for (int i = 0; i < TESTCASE_REPEAT_TIMES; ++i) {
        if (m_rename_case_mode) {
            testcase_renamer(stmts, testcase_stmts_renamed_v[i]);
        } else {
            testcase_stmts_renamed_v[i] = stmts;
        }
    }

    set<int> fail_stmt_indexs;

    LOG_(2) << endl;

    for (int i = 0; i < TESTCASE_REPEAT_TIMES; ++i) {
        INIT_QUIET_AS();
        QUIET_AS(4);

        if (!m_rename_case_mode) {
            reset_db();
        }

        RESET_QUIET_AS();

        for (int j = 0; j < (int)testcase_stmts_renamed_v[i].size(); ++j) {
            if (fail_stmt_indexs.count(j)) {
                // ignore error stmt.
                errmsgs_v[i].push_back("");
                results_v[i].push_back(vector<string>());
            } else {
                auto const &stmt = testcase_stmts_renamed_v[i][j];

                if (stmt.size() < 1000) {
                    auto hint_info =
                        "\rrepeat time: " + to_string(i + 1) + "/" +
                        to_string(TESTCASE_REPEAT_TIMES) +
                        ", stmt process: " + to_string(j + 1) + "/" +
                        to_string(testcase_stmts_renamed_v[i].size()) +
                        ", stmt = " +
                        boost::replace_all_copy(stmt, "\n", " ").substr(0, 100);
                    LOG_(2) << hint_info;
                    cout.flush();

                    LOG_(3) << SHELL_GREEN "[execute] " SHELL_RESET
                            << UtilsString::string_to_one_line(stmt) << endl;
                }
                vector<string> result;

                INIT_QUIET_AS();
                QUIET_AS(4);

                client->execute_stmt(stmt, errmsg, result,
                                     blacklist_regex.get(),
                                     whitelist_regex.get());

                RESET_QUIET_AS();

                errmsgs_v[i].push_back(errmsg);
                results_v[i].push_back(result);

                if (i == 0) {
                    msg_handler(errmsg);
                }

                if (errmsg.empty()) {
                    LOG_(3) << SHELL_GREEN "[execute SUCCESS]" SHELL_RESET
                            << "Execution success." << endl;
                } else {
                    LOG_(3) << SHELL_RED "[execute ERROR]" SHELL_RESET << errmsg
                            << endl;
                    {
                        // TODO: remove it.
                        static FILE *file;
                        if (file == NULL) {
                            file = fopen("/dev/shm/sql_errmsgs", "w");
                        }
                        fprintf(file, "%s\n",
                                UtilsString::string_to_one_line(errmsg).data());
                        fflush(file);
                    }

                    if (errmsg.find("Syntax error, permission violation, or "
                                    "other nonspecific error ") !=
                        string::npos) {
                        throw SQLMixLogicErrorException(
                            (string)SHELL_RED
                            "[SQLMix Logic Error: DBMS Internal "
                            "Error]" SHELL_RESET " at statement " +
                            "\"" + stmts[j] + "\"");
                    }
                }
            }
        }

        for (int j = 0; j < (int)testcase_stmts_renamed_v[i].size(); ++j) {
            if (!errmsgs_v[i][j].empty()) {
                // statement j th failed.
                // ignore it in the future.
                fail_stmt_indexs.insert(j);
            }
        }
    }

    for (int j = 0; j < (int)stmts.size(); ++j) {
        std::sort(results_v[0][j].begin(), results_v[0][j].end());
        std::sort(results_v[1][j].begin(), results_v[1][j].end());

        if (errmsgs_v[0][j].empty() && !errmsgs_v[1][j].empty()) {
            if (m_rename_case_mode) {
                m_rename_case_mode = false;
                m_reset_db_fast_mode = false;
                exe_testcase(content, msg_handler);
                m_reset_db_fast_mode = true;
                m_rename_case_mode = true;
            } else if (m_reset_db_fast_mode) {
                // double check.
                m_reset_db_fast_mode = false;
                exe_testcase(content, msg_handler);
                m_reset_db_fast_mode = true;
            } else {
                throw SQLMixLogicErrorException(
                    (string)SHELL_RED
                    "[SQLMix Logic Error SUCCESS vs FAILED]" SHELL_RESET
                    " at statement " +
                    "\"" + stmts[j] + "\"");
            }
        }

        if (errmsgs_v[0][j].empty() && errmsgs_v[1][j].empty() &&
            results_v[0][j] != results_v[1][j]) {
            if (m_rename_case_mode) {
                m_rename_case_mode = false;
                m_reset_db_fast_mode = false;
                exe_testcase(content, msg_handler);
                m_reset_db_fast_mode = true;
                m_rename_case_mode = true;
            } else if (m_reset_db_fast_mode) {
                // double check.
                m_reset_db_fast_mode = false;
                exe_testcase(content, msg_handler);
                m_reset_db_fast_mode = true;
            } else {
                throw SQLMixLogicErrorException(
                    (string)SHELL_RED
                    "[SQLMix Logic Error RESULT DIFF]" SHELL_RESET
                    " at statement " +
                    "\"" + stmts[j] + "\"");
            }
        }
    }

    INIT_QUIET_AS();
    QUIET_AS(4);

    if (!m_rename_case_mode) {
        reset_db();
    }

    RESET_QUIET_AS();

    LOG_(2) << endl;
}

void ShellManager::trim_sql_file(string file_abs_path) {
    LOG_(3) << "TRIM FILE ing ... " << file_abs_path << endl;

    file_abs_path = boost::algorithm::trim_copy(file_abs_path);

    string content = getfilecontent(file_abs_path);
    vector<string> stmts;

    split_statements_smart(content, stmts);

    bool logic_error_detected = false;
    bool runtime_error_detected = false;

    INIT_QUIET_AS();
    QUIET_AS(4);

    try {
        exe_testcase(content);
    } catch (const SQLMixLogicErrorException &e) {
        logic_error_detected = true;
    } catch (const SQLMixRuntimeException &e) {
        runtime_error_detected = true;
        m_conn(m_odbc_conn_str);
    }

    RESET_QUIET_AS();

    if (!logic_error_detected && !runtime_error_detected) {
        LOG_(2) << SHELL_RED "[Error]" SHELL_RESET
                             " Sqlmix Logic Error or Runtime Error not "
                             "detected. No need to trim."
                << endl;
        return;
    } else {
        LOG_(2) << SHELL_GREEN "[SUCCESS]" SHELL_RESET
                << (logic_error_detected ? " Sqlmix Logic Error "
                                         : "Sqlmix Runtime Error")
                << "detected. Start to trim." << endl;
    }

    int steps = 1;

    while (steps < INT_MAX && (long long)steps * 2 < stmts.size()) {
        steps *= 2;
    }

    while (steps >= 1) {
        LOG_(3) << SHELL_GREEN "[SUCCESS]" SHELL_RESET " trim steps = " << steps
                << ", current size = " << stmts.size() << endl;

        vector<bool> if_keep(stmts.size(), true);

        for (int i = 0; i < (int)stmts.size(); i += steps) {
            // try to remove stmts [i, i + steps)

            vector<string> stmts_to_test;

            for (int j = 0; j < (int)stmts.size(); ++j) {
                if (if_keep[j] && !(i <= j && j < i + steps)) {
                    stmts_to_test.push_back(stmts[j]);
                }
            }

            bool logic_error_detected_after_remove = false;
            bool runtime_error_detected_after_remove = false;

            INIT_QUIET_AS();
            QUIET_AS(4);

            try {
                string content_to_test;
                for (const auto & stmt : stmts_to_test) {
                    content_to_test += stmt;
                    content_to_test.push_back('\0');
                }
                exe_testcase(content_to_test);
            } catch (const SQLMixLogicErrorException &e) {
                logic_error_detected_after_remove = true;
            } catch (const SQLMixRuntimeException &e) {
                runtime_error_detected_after_remove = true;
                m_conn(m_odbc_conn_str);
            }

            RESET_QUIET_AS();

            if (logic_error_detected_after_remove ||
                runtime_error_detected_after_remove) {
                for (int j = i; j < i + steps && j < (int)stmts.size(); ++j) {
                    if_keep[j] = false;
                }
            }
        }

        vector<string> stmts_after_trim_this_step;

        for (int j = 0; j < (int)stmts.size(); ++j) {
            if (if_keep[j]) {
                stmts_after_trim_this_step.push_back(stmts[j]);
            }
        }

        stmts = stmts_after_trim_this_step;
        steps /= 2;
    }

    LOG_(2) << SHELL_GREEN "[SUCCESS]" SHELL_RESET
            << "Testcase after trim: " << endl;
    
    for (const auto & stmt : stmts) {
        LOG_(2) << UtilsString::string_to_one_line(stmt) << " -- " << endl;
    }
}

void ShellManager::import_sql_file_meta(string file_abs_path) {
    LOG_(3) << "IMPORT SQL FILE with metadata " << file_abs_path << endl;

    vector<string> stmts;

    file_abs_path = boost::algorithm::trim_copy(file_abs_path);

    string content = getfilecontent(file_abs_path);

    exe_testcase_metadata_persistence_v2(content);
}

void ShellManager::import_sql_dir_meta(std::string dir_abs_path,
                                       std::string const &begin_flag) {
    import_sql_dir(dir_abs_path, begin_flag, true);
}

void ShellManager::import_sql_file(string file_abs_path) {
    LOG_(3) << "IMPORT FILE ing ... " << file_abs_path << endl;

    vector<string> stmts;

    file_abs_path = boost::algorithm::trim_copy(file_abs_path);

    string content = getfilecontent(file_abs_path);

    exe_testcase(content);
}

void ShellManager::import_sql_dir(string dir_abs_path, string const &start_flag,
                                  bool with_metadata) {
    dir_abs_path = boost::algorithm::trim_copy(dir_abs_path);
    vector<string> testcase_contents;
    vector<string> filenames;
    FileUtils::get_testsuite(dir_abs_path, testcase_contents, filenames);

    vector<pair<string, string> > filename_content_pair;

    for (int i = 0; i < (int)testcase_contents.size(); ++i) {
        auto const &content = testcase_contents[i];
        auto const &filename = filenames[i];
        filename_content_pair.push_back(make_pair(filename, content));
    }

    sort(filename_content_pair.begin(), filename_content_pair.end());

    int begin_index =
        upper_bound(filename_content_pair.begin(), filename_content_pair.end(),
                    make_pair(start_flag, string(""))) -
        filename_content_pair.begin();

    for (int i = begin_index; i < (int)filename_content_pair.size(); ++i) {
        auto const &content = filename_content_pair[i].second;
        auto const &filename = filename_content_pair[i].first;

        if (filename == start_flag) {
            continue;
        }

        LOG_(2) << SHELL_GREEN "[FILENAME]" SHELL_RESET " " << filename << endl;

        if (with_metadata) {
            exe_testcase_metadata_persistence_v4(content);
        } else {
            exe_testcase(content);
        }
    }
}

void ShellManager::cmd_import_sql_file_meta() {
    string file_abs_path;

    getline(cin, file_abs_path);

    import_sql_file_meta(file_abs_path);
}

void ShellManager::cmd_import_sql_dir_meta() {
    string line;
    string file_abs_path;
    string start_flag;

    getline(cin, line);
    stringstream stream(line);
    stream >> file_abs_path >> start_flag;
    import_sql_dir_meta(file_abs_path, start_flag);
}

void ShellManager::cmd_import_sql_file() {
    string file_abs_path;

    getline(cin, file_abs_path);

    import_sql_file(file_abs_path);
}

void ShellManager::cmd_import_sql_dir() {
    string line;
    string file_abs_path;
    string start_flag;

    getline(cin, line);
    stringstream stream(line);
    stream >> file_abs_path >> start_flag;
    import_sql_dir(file_abs_path, start_flag);
}

void ShellManager::cmd_clean() {
    Metadata cur;
    vector<string> drop_stmts;

    get_metadata(cur);
    drop_stmt_generator(cur, drop_stmts);

    for (auto const &drop_stmt : drop_stmts) {
        string errmsg;
        vector<string> result;
        client->execute_stmt(drop_stmt, errmsg, result);
    }
}

void ShellManager::report_client_unavaliable() {
    LOG_(1) << SHELL_RED "[ERROR]" SHELL_RESET "Client Unavaliable" << endl;
}

void ShellManager::exec(string const &odbc_conn_str,
                        string const &meta_query_str,
                        vector<string> const &reset_stmts,
                        string const &blacklist, string const &whitelist,
                        bool reconnect_when_reset, bool interactive_with_stdin,
                        bool reset_db_fast_mode, bool rename_case_mode) {
    InitConfig config;

    config.odbc_conn_str = odbc_conn_str;
    config.metaquery = meta_query_str;
    config.reset_stmt_vector = reset_stmts;
    config.stmt_execution_blacklist = blacklist;
    config.stmt_execution_whitelist = whitelist;
    config.reconnect_when_reset = reconnect_when_reset;
    config.interactive_with_stdin = interactive_with_stdin;
    config.reset_db_fast_mode = reset_db_fast_mode;
    config.rename_case_mode = rename_case_mode;

    exec(config);
}

void ShellManager::exec(InitConfig const &config) {

    init_config = config;

    m_reset_db_fast_mode = config.reset_db_fast_mode;
    m_rename_case_mode = config.rename_case_mode;

    auto sqlsim_debug_level = SQLSIM_DEBUG_LEVEL;
    if (sqlsim_debug_level != NULL) {
        set_debug_verbose_level(atoi(sqlsim_debug_level));
    }

    if (!config.stmt_execution_blacklist.empty()) {
        blacklist_regex = shared_ptr<boost::xpressive::sregex>(
            new boost::xpressive::sregex(boost::xpressive::sregex::compile(
                config.stmt_execution_blacklist)));
    }

    if (!config.stmt_execution_whitelist.empty()) {
        whitelist_regex = shared_ptr<boost::xpressive::sregex>(
            new boost::xpressive::sregex(boost::xpressive::sregex::compile(
                config.stmt_execution_whitelist)));
    }

    LOG_(3) << SHELL_GREEN "[ODBC conn arg]" SHELL_RESET " "
            << config.odbc_conn_str << endl;

    string cmd;
    string line;
    string errmsg;
    vector<string> query_result;

    metaquery = config.metaquery;
    reset_stmt_vector = config.reset_stmt_vector;
    reset_stmt_with_if_check_enable_vector =
        config.reset_stmt_with_if_check_enable_vactor;
    reset_stmts_with_cmd = config.reset_stmts_with_cmd;
    m_reconnect_when_reset = config.reconnect_when_reset;
    m_odbc_conn_str = config.odbc_conn_str;

    if (!config.reset_plugin_DSO.empty()) {
#define LOAD_PLUGIN_FUNC(NAME)                                              \
    reset_plugin_DSO.NAME =                                                 \
        (ResetPluginDSO::NAME##_func_type)dlsym(handle, #NAME);             \
    if (!reset_plugin_DSO.NAME) {                                           \
        fprintf(stderr,                                                     \
                "[WARN] load " #NAME " from reset_plugin_DSO failed: %s\n", \
                dlerror());                                                 \
    } else {                                                                \
        fprintf(stderr, "[INFO] load " #NAME                                \
                        " from reset_plugin_DSO successfully\n.");          \
    }

        std::vector<std::string> dsofilepath_list;
        boost::split(dsofilepath_list, config.reset_plugin_DSO.data(),
                     boost::is_any_of(":"));

        for (const auto &dsofilepath : dsofilepath_list) {
            void *handle = dlopen(dsofilepath.data(), RTLD_LAZY);

            if (handle) {
                LOAD_PLUGIN_FUNC(reset_dbms);
                LOAD_PLUGIN_FUNC(get_metadata);
            } else {
                fprintf(stderr, "[ERROR] load reset_plugin_DSO error: %s\n",
                        dlerror());
                exit(1);
            }
        }
    }

    if (config.reset_when_create) {
        reset_db_with_success_check();
    } else {
        m_conn(config.odbc_conn_str);
    }

    if (!config.interactive_with_stdin) {
        return;
    }

    while (cin >> cmd) {
        if (cmd == "EXE") {
            cmd_exe();
            // } else if (cmd == "CONN") {
            //     cmd_conn();
        } else if (cmd == "META") {
            cmd_meta();
        } else if (cmd == "IMPORT_META") {
            cmd_import_metadata();
        } else if (cmd == "EXPORT_META") {
            cmd_export_metadata();
        } else if (cmd == "PRINT_META") {
            cmd_print_stored_metadata();
        } else if (cmd == "EXPORT_SQL_MODE") {
            string line;
            getline(cin, line);
            m_export_sql_lowtk_uppkw_mode = true;
            m_export_sql_lowtk_uppkw_dir = boost::algorithm::trim_copy(line);
        } else if (cmd == "QUERY_STMT_META") {
            cmd_query_stmt_metadata();
        } else if (cmd == "IMPORT_SQL_FILE_META") {
            cmd_import_sql_file_meta();
        } else if (cmd == "IMPORT_SQL_FILE") {
            cmd_import_sql_file();
        } else if (cmd == "IMPORT_SQL_DIR_META") {
            cmd_import_sql_dir_meta();
        } else if (cmd == "IMPORT_SQL_DIR") {
            cmd_import_sql_dir();
        } else if (cmd == "TRIM") {
            cmd_trim();
        } else if (cmd == "CLEAN") {
            cmd_clean();
        } else if (cmd == "RESET") {
            reset_db();
        } else if (cmd == "FAST_RESET_MODE") {
            m_reset_db_fast_mode = true;
            m_rename_case_mode = true;
        } else if (cmd == "SLOW_RESET_MODE") {
            m_reset_db_fast_mode = false;
            m_rename_case_mode = false;
        } else {
            LOG_(1) << SHELL_RED "[ERROR]" SHELL_RESET " Unknown command: "
                    << cmd
                    << " (option: EXE, CONN, META, IMPORT_SQL_FILE, "
                       "IMPORT_SQL_DIR, RESET, TRIM, IMPORT_SQL_FILE_META, "
                       "IMPORT_SQL_DIR_META, IMPORT_META, EXPORT_META, "
                       "PRINT_META, QUERY_STMT_META, FAST_RESET_MODE, "
                       "SLOW_RESET_MODE)"
                    << endl;
        }
    }
}

// utils functions.

void HandleDiagnosticRecord(SQLHANDLE hHandle, SQLSMALLINT hType,
                            RETCODE RetCode,

                            std::vector<std::string> &wsz_messages,
                            std::vector<std::string> &wsz_states,
                            std::vector<int> &i_errors) {
    SQLSMALLINT iRec = 0;
    SQLINTEGER iError;
    SQLCHAR wszMessage[1000];
    SQLCHAR wszState[SQL_SQLSTATE_SIZE + 1];

    if (RetCode == SQL_INVALID_HANDLE) {
        fprintf(stderr, "Invalid handle!\n");
        return;
    }

    while (SQLGetDiagRec(hType, hHandle, ++iRec, wszState, &iError, wszMessage,
                         (SQLSMALLINT)(sizeof(wszMessage) / sizeof(SQLCHAR)),
                         (SQLSMALLINT *)NULL) == SQL_SUCCESS) {
        wsz_messages.push_back((char *)wszMessage);
        wsz_states.push_back((char *)wszState);
        i_errors.push_back(iError);
    }
}

std::vector<string> get_list_result_with_errmsg(void *client,
                                                string const &stmt,
                                                string &errmsg,
                                                bool ignore_result) {
    int column_count_ref;
    return get_list_result_with_errmsg(client, stmt, errmsg, column_count_ref,
                                       ignore_result);
}

std::vector<string> get_list_result_with_errmsg(void *client,
                                                string const &stmt,
                                                string &errmsg,
                                                int &column_count_ref,
                                                bool ignore_result) {
    SQLHDBC hdbc1 = client;
    SQLHSTMT hStmt = NULL;
    SQLRETURN rc;
    errmsg = "";

#define DATA_MAXLEN 512

    vector<string> messages, states;
    vector<int> ierrors;

    TRYODBC(hdbc1, SQL_HANDLE_DBC,
            SQLAllocHandle(SQL_HANDLE_STMT, hdbc1, &hStmt));
    // TODO: set timeout?
    // TRYODBC(hStmt, SQL_HANDLE_STMT, SQLSetStmtAttr(hStmt,
    // SQL_ATTR_QUERY_TIMEOUT, (SQLPOINTER)2, -1));

    thread_local static bool already_check_export_stmt_mode = false;
    thread_local static bool export_stmt_mode;
    thread_local static FILE *f = NULL;

    if (!already_check_export_stmt_mode) {
        already_check_export_stmt_mode = true;
        export_stmt_mode = !!getenv("SQLSIM_EXPORT_STMT");
    }

    if (already_check_export_stmt_mode && export_stmt_mode && f == NULL) {
        // create fd
        string pipe_file_name = string("/root/sql_export_file.") +
                                std::to_string(getppid()) + ".log";
        f = fopen(pipe_file_name.c_str(), "a");
    }

    if (f != NULL) {
        fprintf(f, "%s;", stmt.c_str());
        fflush(f);
    }

    rc = SQLExecDirect(hStmt, (SQLCHAR *)stmt.c_str(), SQL_NTS);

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

    if (rc == SQL_SUCCESS_WITH_INFO) {
        errmsg = "";
    }

    if (rc == SQL_ERROR) {
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));
        if (errmsg == "") {
            errmsg = "00000 * 1 * ANOYMOUS ERROR (hint by griffin)";
        }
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
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));
        return std::vector<string>();
    }

    std::vector<string> result;

    if (column_count == 0 || ignore_result == 1) {
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));
        return std::vector<string>();
    }

    while ((rc = SQLFetch(hStmt)) != SQL_NO_DATA) {
        for (int i = 1; i <= column_count; ++i) {
            if (ret[i] > 0 && ret[i] < 1000) {
                result.push_back(std::string(string_liter[i], ret[i]));
            } else {
                result.push_back("");
            }
        }
    }

    (void)rc;

    column_count_ref = column_count;

    TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
    TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));

    return result;
}

std::vector<string> get_list_result_with_listederrmsg(
    void *client, string const &stmt, std::vector<string> &states,
    std::vector<string> &errmsgs, std::vector<int> &ierrors,
    int &column_count_ref, bool ignore_result) {
    SQLHDBC hdbc1 = client;
    SQLHSTMT hStmt = NULL;
    SQLRETURN rc;

#define DATA_MAXLEN 512

    TRYODBC(hdbc1, SQL_HANDLE_DBC,
            SQLAllocHandle(SQL_HANDLE_STMT, hdbc1, &hStmt));
    // TODO: set timeout?
    // TRYODBC(hStmt, SQL_HANDLE_STMT, SQLSetStmtAttr(hStmt,
    // SQL_ATTR_QUERY_TIMEOUT, (SQLPOINTER)2, -1));

    thread_local static bool already_check_export_stmt_mode = false;
    thread_local static bool export_stmt_mode;
    thread_local static FILE *f = NULL;

    if (!already_check_export_stmt_mode) {
        already_check_export_stmt_mode = true;
        export_stmt_mode = !!getenv("SQLSIM_EXPORT_STMT");
    }

    if (already_check_export_stmt_mode && export_stmt_mode && f == NULL) {
        // create fd
        string pipe_file_name = string("/root/sql_export_file.") +
                                std::to_string(getppid()) + ".log";
        f = fopen(pipe_file_name.c_str(), "a");
    }

    if (f != NULL) {
        fprintf(f, "%s;", stmt.c_str());
        fflush(f);
    }

    rc = SQLExecDirect(hStmt, (SQLCHAR *)stmt.c_str(), SQL_NTS);

    HandleDiagnosticRecord(hStmt, SQL_HANDLE_STMT, rc, errmsgs, states,
                           ierrors);

    if (rc == SQL_ERROR) {
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));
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
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));
        return std::vector<string>();
    }

    std::vector<string> result;

    if (column_count == 0) {
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
        TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));
        return std::vector<string>();
    }

    while ((rc = SQLFetch(hStmt)) != SQL_NO_DATA) {
        for (int i = 1; i <= column_count; ++i) {
            if (ret[i] > 0 && ret[i] < 1000) {
                result.push_back(std::string(string_liter[i], ret[i]));
            } else {
                result.push_back("");
            }
        }
    }

    (void)rc;

    column_count_ref = column_count;

    TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeStmt(hStmt, SQL_CLOSE));
    TRYODBC(hStmt, SQL_HANDLE_STMT, SQLFreeHandle(SQL_HANDLE_STMT, hStmt));

    return result;
}

std::vector<string> get_list_result(SQLHDBC hdbc1, string const &stmt,
                                    bool ignore_result) {
    string errmsg;
    return get_list_result_with_errmsg(hdbc1, stmt, errmsg, ignore_result);
}

void get_odbc_db_status(void *client, Metadata *result,
                        string const &meta_query_str) {
    vector<string> string_vec;

    SQLHDBC hdbc1 = (SQLHDBC)client;

    string_vec = get_list_result(hdbc1, meta_query_str);

    for (int i = 0; i + 3 <= (int)string_vec.size(); i += 3) {
        result->addMetadataRow(string_to_name(string_vec[i + 2]),
                               string_to_type(string_vec[i + 1]),
                               string_to_name(string_vec[i]));
        LOG_(6) << "[" + std::to_string(string_vec[i].length()) + "][" + std::to_string(string_to_name(string_vec[i])) + "]: " << string_vec[i] << std::endl;
        LOG_(6) << "[" + std::to_string(string_vec[i+1].length()) + "][" + std::to_string(string_to_name(string_vec[i + 1])) + "]: " << string_vec[i+1] << std::endl;
        LOG_(6) << "[" + std::to_string(string_vec[i+2].length()) + "][" + std::to_string(string_to_name(string_vec[i + 2])) + "]: " << string_vec[i+2] << std::endl;

    }

    LOG_(6) << result->to_string() << std::endl;
}

// void run_testcase(void *client, vector<string> const &testcase_stmts_orig) {
// static const int TESTCASE_REPEAT_TIMES = 3;

// Metadata cur;
// vector<string> testcase_stmts_renamed_v[TESTCASE_REPEAT_TIMES];
// string errmsg;
// vector<string> errmsgs_v[TESTCASE_REPEAT_TIMES];
// vector<vector<string> > results_v[TESTCASE_REPEAT_TIMES];
// get_odbc_db_status(client, &cur);

// for (int i = 0; i < TESTCASE_REPEAT_TIMES; ++i) {
//     testcase_renamer(cur, testcase_stmts_orig,
//     testcase_stmts_renamed_v[i]);
// }

// set<int> fail_stmt_indexs;

// for (int i = 0; i < TESTCASE_REPEAT_TIMES; ++i) {
//     for (int j = 0; j < (int)testcase_stmts_renamed_v[i].size(); ++j) {
//         if (fail_stmt_indexs.count(j)) {
//             // ignore error stmt.
//             errmsgs_v[i].push_back("");
//             results_v[i].push_back(vector<string>());
//         } else {
//             auto const &stmt = testcase_stmts_renamed_v[i][j];
//             auto result = get_list_result_with_errmsg(client, stmt,
//             errmsg); errmsgs_v[i].push_back(errmsg);
//             results_v[i].push_back(result);
//         }
//     }

//     for (int j = 0; j < (int)testcase_stmts_renamed_v[i].size(); ++j) {
//         if (!errmsgs_v[i][j].empty()) {
//             // statement j th failed.
//             // ignore it in the future.
//             fail_stmt_indexs.insert(j);
//         }
//     }
// }

// vector<string> drop_stmts;

// cur.clear();
// get_odbc_db_status(client, &cur);
// drop_stmt_generator(cur, drop_stmts);

// for (auto const &drop_stmt : drop_stmts) {
//     get_list_result_with_errmsg(client, drop_stmt, errmsg);
// }
// }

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

}  // namespace UtilsODBC