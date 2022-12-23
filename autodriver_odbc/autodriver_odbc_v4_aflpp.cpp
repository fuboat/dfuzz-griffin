#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <ctype.h>
#include <string>
#include <iostream>
#include <thread>
#include <cassert>
#include <future>
#include <sys/signal.h>
#include <sys/wait.h>
#include <sys/prctl.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <arpa/inet.h>
#include <netinet/in.h>
#include <netdb.h>
#include <chrono>
#include <sys/wait.h>
#include <sys/time.h>
#include <thread>
#include <mutex>
#include <condition_variable>
#include <memory>

#include "../include/utils_string.hh"
#include "../include/utils_odbc.hh"
#include "../include/utils_coverage_of_errmsg.hh"
#include "../include/ini_utils.hh"
#include "../include/utils_ini_v2.hh"
#include "../include/utils_timeout.hh"
#include <boost/xpressive/xpressive.hpp>

#define FAST_ROUGH_MODE
#define BOOST_STACKTRACE_USE_ADDR2LINE
#include <boost/stacktrace.hpp>

unsigned char * get_afl_area_ptr();
unsigned int get_afl_map_size();

#ifndef __AFL_FUZZ_TESTCASE_LEN

unsigned char __afl_area_ptr[1];
unsigned int __afl_map_size = 1;
ssize_t fuzz_len;
unsigned char fuzz_buf[1024000];

#define __AFL_FUZZ_TESTCASE_LEN fuzz_len
#define __AFL_FUZZ_TESTCASE_BUF fuzz_buf
#define __AFL_FUZZ_INIT() ;
#define __AFL_LOOP(x) \
    ((fuzz_len = read(0, fuzz_buf, sizeof(fuzz_buf))) > 0 ? 1 : 0)
#define __AFL_INIT() ;
#define __AFL_COVERAGE() ;
#define __AFL_COVERAGE_START_OFF() ;
#define __AFL_COVERAGE_DISCARD() ;
#define __AFL_COVERAGE_ON() ;
#define __AFL_COVERAGE_OFF() ;
#define __AFL_COVERAGE_SKIP() ;
#endif

__AFL_COVERAGE();
__AFL_FUZZ_INIT();

using namespace std;

#define SQLSIM_DEBUG getenv("SQLSIM_DEBUG")

void get_worker_process(string const & dsn_name, int client_id, function<string(void)> &init_func,
                    function<string(string)> &loop_func) {
    static UtilsODBC::ShellManager * shell = NULL;

    init_func = [client_id, dsn_name]()->string {

        shell = new UtilsODBC::ShellManager;
        // std::cerr << "client_id = " << client_id << std::endl;
        UtilsODBC::init_shell_manager_with_id(dsn_name, *shell, client_id, false);

        return "";
    };

    loop_func = [](string testcase_content) -> string {

        assert(shell != NULL);

        vector<string> stmts;
        split_statements_smart(testcase_content, stmts);

        for (const auto &stmt : stmts) {
            shell->exe(stmt);
        }

        return "";
    };
}

int main(int argc, char **argv) {
    if (argc != 3) {
        std::cerr << "Please set $1 as ODBC Data Source Name, $2 as ODBC client pool size." << endl;
        exit(1);
    }

    set_debug_verbose_level(0);

    if (getenv("SQLSIM_DEBUG_LEVEL") != NULL) {
        set_debug_verbose_level(atoi(getenv("SQLSIM_DEBUG_LEVEL")));
    }

    auto dsn = string(argv[1]);
    auto pool_size = atoi(argv[2]);

    UtilsConfigMap::ConfigMap config_map =
        UtilsIni_v2::IniParser(getfilecontent("/root/.odbc.ini"))
            .get_sub_map_by_prefix(dsn + ".");
    assert(config_map.count(UtilsConfigMap::SQLSIM_INI_CLIENT_ID_TOKEN));
    assert(config_map.count(UtilsConfigMap::SQLSIM_RESET_BASH_SCRIPT_TOKEN));

    __AFL_INIT();

    srand(getpid() * time(0));

    system(config_map[UtilsConfigMap::SQLSIM_RESET_BASH_SCRIPT_TOKEN].data());

    const char * buf = (const char *) __AFL_FUZZ_TESTCASE_BUF;

    int client_id = 0;

    std::vector<std::unique_ptr<MultiprocessWithTimeout> > process_pool;

    while (__AFL_LOOP(90000)) {

        int len = __AFL_FUZZ_TESTCASE_LEN;

        auto testcase_content = string(buf, len);

        if (process_pool.empty()) {
            for (int i = 0; i < pool_size; ++i) {
                function<string()> init_func;
                function<string(string)> loop_func;

                get_worker_process(dsn, client_id, init_func, loop_func);
                ++ client_id;

                auto ptr = std::make_unique<MultiprocessWithTimeout>(init_func, loop_func);

                process_pool.push_back(std::move(ptr));
                process_pool.back()->start_init();
            }
        }

        string exe_ret;
        bool success;
        string reason;

        process_pool.back()->wait_with_timeout(100, exe_ret, success, reason);

        if (success) {
            process_pool.back()->start_loop(testcase_content);
            process_pool.back()->wait_with_timeout(500, exe_ret, success,
                                                   reason);
        }

        process_pool.pop_back();
    }

    for (;;); // some driver may throw error when exist program.
    // use timeout instead.

    return 0;
}