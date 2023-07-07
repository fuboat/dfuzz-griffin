#ifndef UTILS_ODBC_HH
#define UTILS_ODBC_HH
#include <sql.h>
#include <sqlext.h>
#include <sqltypes.h>

#include <boost/algorithm/string.hpp>
#include <boost/xpressive/xpressive.hpp>
#include <cassert>
#include <iostream>
#include <memory>
#include <stdexcept>
#include <string>
#include <vector>
#include <functional>

#include "../include/debug_helper.hh"
#include "../include/file_utils.hh"
#include "../include/ini_utils.hh"
#include "../include/logging_output.hh"
#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/stmt_generator.hh"
#include "../include/testcase_renamer.hh"
#include "../include/utils.hh"
#include "../include/utils_config_map.hh"
#include "../include/metadata_persistent_storage.hh"

namespace UtilsODBC {

struct OdbcSingleton {
    SQLHENV henv;

    SQLHENV get_henv();
    static OdbcSingleton &GetInstance();

   private:
    OdbcSingleton();

    // Delete copy/move so extra instances can't be created/moved.
    OdbcSingleton(const OdbcSingleton &) = delete;
    OdbcSingleton &operator=(const OdbcSingleton &) = delete;
    OdbcSingleton(OdbcSingleton &&) = delete;
    OdbcSingleton &operator=(OdbcSingleton &&) = delete;
    ~OdbcSingleton();
};

struct SQLMixLogicErrorException : public std::exception {
   public:
    SQLMixLogicErrorException(const std::string &msg);
    virtual const char *what() const throw();

    const std::string m_msg;
};

struct SQLMixRuntimeException : public std::exception {
    public:
    SQLMixRuntimeException(const std::string & msg);
    virtual const char * what() const throw();

    const std::string m_msg;
};

struct Client {
    Client() = default;
    virtual void execute_stmt(std::string const &stmt, std::string &errmsg,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false) = 0;
    virtual void execute_stmt(std::string const &stmt,
                              std::vector<string> & errmsgs,
                              std::vector<string> & states,
                              std::vector<int> & ierrors,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false) = 0;

    virtual void get_metadata_status(Metadata &metadata,
                             std::string const &meta_query_str) = 0;
    // virtual ~Client() noexcept(false) = default;
};

struct OdbcClient : Client {
    SQLHENV henv;
    SQLHDBC hdbc;

    OdbcClient(std::string const &conn);
    virtual void execute_stmt(std::string const &stmt, std::string &errmsg,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false);
    virtual void execute_stmt(std::string const &stmt,
                              std::vector<string> & errmsgs,
                              std::vector<string> & states,
                              std::vector<int> & ierrors,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false);

    virtual void get_metadata_status(Metadata &metadata,
                             std::string const &meta_query_str);
    virtual ~OdbcClient() noexcept(false);
};

struct OdbcClientWithTimer : OdbcClient {

    OdbcClientWithTimer(std::string const &conn);
    virtual void execute_stmt(std::string const &stmt, std::string &errmsg,
                      std::vector<std::string> &query_result,
                      boost::xpressive::sregex *blacklist = NULL,
                      boost::xpressive::sregex *whitelist = NULL,
                      bool ignore_result = false) override;
    virtual void get_metadata_status(Metadata &metadata,
                             std::string const &meta_query_str) override;
    virtual ~OdbcClientWithTimer();
};

struct ShellManager {
    std::shared_ptr<Client> client;
    std::string metaquery;
    std::vector<std::string> reset_stmt_vector;
    std::vector<std::tuple<std::string, bool> > reset_stmt_with_if_check_enable_vector;
    std::string reset_stmts_with_cmd;
    std::shared_ptr<boost::xpressive::sregex> blacklist_regex, whitelist_regex;
    boost::xpressive::sregex errmsg_mining_rule_regex;
    string errmsg_mining_rule;
    std::shared_ptr<ShellManager> proxy_client;
    bool m_reconnect_when_reset;
    bool m_reset_db_fast_mode;
    bool m_rename_case_mode;
    bool m_export_sql_lowtk_uppkw_mode = false;
    std::string m_export_sql_lowtk_uppkw_dir;
    std::string m_odbc_conn_str;

    std::shared_ptr<MetadataPersistentStorage> store;

    struct InitConfig {
        // the odbc arg for connection
        std::string odbc_conn_str;

        // the sql stmt for meta query
        std::string metaquery;
        
        // the sql stmts to reset database
        std::vector<std::string> reset_stmt_vector;

        // the sql stmts to reset database; if the second value of the tuple is 'true', then
        // the stmt must succeed.
        std::vector<std::tuple<std::string, bool> > reset_stmt_with_if_check_enable_vactor;

        // the shell command to reset database
        std::string reset_stmts_with_cmd;

        // the DSO plugin for resetting.
        std::string reset_plugin_DSO;

        // reset when create?
        bool reset_when_create = false;
        
        // the blacklist of stmt execution (format: perl regex).
        std::string stmt_execution_blacklist;
        // the whitelist of stmt execution (format: perl regex).
        std::string stmt_execution_whitelist;

        // reconnect the odbc when reset ?
        bool reconnect_when_reset = false;
        // stdin interactive ?
        bool interactive_with_stdin = true;
        // reset DBMS fast ?
        bool reset_db_fast_mode = false;
        // rename test case ?
        bool rename_case_mode = false;

        // config map.
        UtilsConfigMap::ConfigMap config_map;
    };

    struct ResetPluginDSO {
        typedef BOOL (*reset_dbms_func_type)(ShellManager *);
        typedef void (*get_metadata_func_type)(ShellManager *, Metadata &);
        
        reset_dbms_func_type reset_dbms;
        get_metadata_func_type get_metadata;

        ResetPluginDSO() : reset_dbms(NULL), get_metadata(NULL) {}
    };

    InitConfig init_config;
    ResetPluginDSO reset_plugin_DSO;

    void m_conn(std::string line);

    void cmd_exe();
    void cmd_export_metadata();
    void cmd_import_metadata();
    void cmd_print_stored_metadata();
    void cmd_query_stmt_metadata();
    void cmd_conn();
    void cmd_meta();
    void cmd_trim();
    void cmd_import_sql_file_meta();
    void cmd_import_sql_file();
    void cmd_import_sql_dir_meta();
    void cmd_import_sql_dir();
    void cmd_clean();
    
    // return true if success
    bool reset_db_with_success_check();
    void reset_db();
    void reset_slow();
    void reset_fast();

    // get metadata
    void get_metadata(Metadata &);

    void exe(std::string const &line);
    void exe_with_result(std::string const &line,
                         std::string & errmsg, 
                         std::vector<std::string> & result,
                         bool ignore_result = false);
    void exe_testcase_metadata_persistence(std::string const &content);
    void exe_testcase_metadata_persistence_v2(std::string const &content);
    void exe_testcase_metadata_persistence_v4(std::string const &content);
    void exe_testcase_metadata_v3(std::string const &content,
                                  vector<string> &stmt_lowtk_uppkw_vec,
                                  vector<Metadata> &adds,
                                  vector<Metadata> &dels,
                                  vector<Metadata> &uses);
    void exe_testcase_metadata_v4(std::string const &content,
                                  vector<string> &stmts,
                                  vector<Metadata> &adds,
                                  vector<Metadata> &dels,
                                  vector<Metadata> &uses);
    /* This version will remove statements which fail to execute. */
    void exe_testcase_metadata_v4_1(std::string const &content,
                                  vector<string> &stmts,
                                  vector<Metadata> &adds,
                                  vector<Metadata> &dels,
                                  vector<Metadata> &uses);
    /* This version will remove statements which fail to execute. */
    void exe_testcase_metadata_v5(std::string const &content,
                                  vector<string> &stmts,
                                  vector<Metadata> &adds,
                                  vector<Metadata> &dels,
                                  vector<Metadata> &uses);
    void exe_testcase(
        std::string const &content,
        std::function<void(const std::string &)> const &msg_handler =
            [](const string &) {});
    void trim_sql_file(std::string file_abs_path);
    void import_sql_file_meta(std::string file_abs_path);
    void import_sql_dir_meta(std::string dir_abs_path,
                        std::string const &begin_flag = "");
    void import_sql_file(std::string file_abs_path);
    void import_sql_dir(std::string dir_abs_path,
                        std::string const &begin_flag = "",
                        bool with_metadata = false);
    void report_client_unavaliable();

    void exec(std::string const &odbc_conn_str,
              std::string const &meta_query_str,
              std::vector<std::string> const &reset_stmts,
              std::string const &blacklist, std::string const &whitelist,
              bool reconnect_when_reset, bool interactive_with_stdin = true,
              bool reset_db_fast_mode = false, bool rename_case_mode = false);
    
    void exec(InitConfig const & config);
};

struct OdbcInitResult {
    UtilsConfigMap::ConfigMap config_map;
};

void init_shell_manager(string const &dsn_name, UtilsODBC::ShellManager &shell,
                        bool interactive_with_stdin);

void init_shell_manager_with_args(string const &dsn_name,
                                  UtilsODBC::ShellManager &shell,
                                  bool interactive_with_stdin,
                                  std::vector<std::string> const &argvs);

OdbcInitResult init_shell_manager_v2(string const &dsn_name,
                                     UtilsODBC::ShellManager &shell,
                                     bool interactive_with_stdin);

void init_shell_manager_with_id(string const &dsn_name,
                                UtilsODBC::ShellManager &shell, int id,
                                bool interactive_with_stdin);

void init_shell_manager(UtilsConfigMap::ConfigMap const &config_map,
                        UtilsODBC::ShellManager &shell,
                        bool interactive_with_stdin);

void init_shell_manager_with_id(UtilsConfigMap::ConfigMap const &config_map,
                                UtilsODBC::ShellManager &shell, int id,
                                bool interactive_with_stdin);

}  // namespace UtilsODBC

#endif