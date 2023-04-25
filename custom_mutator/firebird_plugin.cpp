#include "../include/utils_odbc.hh"

#include <cassert>

#define SQLSIM_DEBUG_LEVEL getenv("SQLSIM_DEBUG_LEVEL")

static int dbid = 0;

// extern "C" void test();

__attribute__((constructor))
void on_load() {
    // auto sqlsim_debug_level = SQLSIM_DEBUG_LEVEL;
    // if (sqlsim_debug_level != NULL) {
    //     set_debug_verbose_level(atoi(sqlsim_debug_level));
    // }
}

extern "C" BOOL reset_dbms(UtilsODBC::ShellManager * shell) {

    string errmsg;
    vector<string> result;

    string dbtemplatename = shell->init_config.config_map["DBNAMETEMPLATE"];

    if (dbtemplatename.empty()) {
        std::cerr << "Please set DBTEMPLATENAME in your odbc config!!!" << std::endl;
        exit(1);
    }

    if (shell->client.get() != NULL) {
        shell->client->execute_stmt("commit;", errmsg, result);
    }
    
    std::string conn_arg = shell->m_odbc_conn_str + ";DBNAME=" + dbtemplatename + std::to_string(dbid);
    ++ dbid;
    LOG_(1) << "[CONN ARG] " << conn_arg << std::endl;
    shell->m_conn(conn_arg);

    shell->client->execute_stmt("create table resetdbmscheck (y int)", errmsg, result);

    if (errmsg == "") {
        return true;
    } else {
        return false;
    }
}
