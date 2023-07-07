#include "../../include/utils_odbc.hh"
#include "../../include/utils_ini_v2.hh"
#include <iostream>
#include <cassert>
#include <cstdio>

#define TARGET_DSN_NAME "TARGET_DSN_NAME"
#define N_DUCKDB_CLIENT "N_DUCKDB_CLIENT"

const char * env_target_dsn_name;
const char * env_n_duckdb_client;

std::vector<UtilsODBC::ShellManager>* clients_prepare;
int n_duckdb_client;
int cur_duckdb_client_id;

void init_plugin() __attribute__((constructor));
void init_plugin() {
    env_target_dsn_name = getenv(TARGET_DSN_NAME);
    env_n_duckdb_client = getenv(N_DUCKDB_CLIENT);

    if (env_target_dsn_name == NULL || env_n_duckdb_client == NULL) {
        std::cerr << "Please set env " TARGET_DSN_NAME " and " N_DUCKDB_CLIENT
                     " as the duckdb dsn name you want to run."
                  << std::endl;
        exit(1);
    }

    n_duckdb_client = atoi(env_n_duckdb_client);
    cur_duckdb_client_id = 0;
    clients_prepare = new std::vector<UtilsODBC::ShellManager>;
    clients_prepare->resize(n_duckdb_client);

    assert(env_target_dsn_name != NULL);

    auto ini_parser = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH));
    auto config_map =
        ini_parser.get_sub_map_by_prefix(string(env_target_dsn_name) + ".");

    for (auto & shell : *clients_prepare) {
        UtilsODBC::init_shell_manager(config_map, shell, false);
        shell.exe("PRAGMA threads=1;");
    }

    fprintf(stderr,
            "[PLUGIN] Checking client id, n_duckdb_client and client count: %d(%lx) "
            "vs %d(%lx) vs %d(%lx)\n",
            cur_duckdb_client_id, (unsigned long)&cur_duckdb_client_id, n_duckdb_client, (unsigned long) &n_duckdb_client, (int)clients_prepare->size(), (unsigned long) clients_prepare);
}

extern "C" BOOL reset_dbms(UtilsODBC::ShellManager * shell) {
    fprintf(stderr,
            "[PLUGIN] Checking client id, n_duckdb_client and client count: %d(%lx) "
            "vs %d(%lx) vs %d(%lx)\n",
            cur_duckdb_client_id, (unsigned long)&cur_duckdb_client_id, n_duckdb_client, (unsigned long) &n_duckdb_client, (int)clients_prepare->size(), (unsigned long) clients_prepare);

    if (cur_duckdb_client_id < n_duckdb_client) {
        // replace the client into a empty client.
        assert(cur_duckdb_client_id < clients_prepare->size());
        fprintf(stderr, "[PLUGIN] try to assign the smart point...\n");
        shell->client = (*clients_prepare)[cur_duckdb_client_id].client;
        fprintf(stderr, "[PLUGIN] reset dbms successfully, cur_duckdb_client_id = %d, pid = %d\n", cur_duckdb_client_id, getpid());
        ++ cur_duckdb_client_id;
        return true;
    } else {
        fprintf(stderr, "[PLUGIN] reset dbms failed, cur_duckdb_client_id = %d, pid = %d\n", cur_duckdb_client_id, getpid());
        return false;
    }
}