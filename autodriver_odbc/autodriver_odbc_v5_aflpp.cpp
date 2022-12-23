#define SQLSIM_TIMEOUT_MS() \
    (getenv("SQLSIM_TIMEOUT_MS") ? atoi(getenv("SQLSIM_TIMEOUT_MS")) : 1000)

#define ODBC_KEY_RESET_SCRIPT(reset_level) \
    ("ResetScriptLevel" + std::to_string(reset_level))

#define ODBC_KEY_RESET_TIMEOUT(reset_level) \
    ("ResetTimeoutLevel" + std::to_string(reset_level))

#define SQLSIM_DEBUG getenv("SQLSIM_DEBUG")
#define SQLSIM_DEBUG_LEVEL() \
    (getenv("SQLSIM_DEBUG_LEVEL")? atoi(getenv("SQLSIM_DEBUG_LEVEL")) : 0)

#include <arpa/inet.h>
#include <ctype.h>
#include <fcntl.h>
#include <netdb.h>
#include <netinet/in.h>
#include <stdlib.h>
#include <sys/prctl.h>
#include <sys/signal.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#include <boost/archive/text_iarchive.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/vector.hpp>
#include <boost/serialization/version.hpp>
#include <boost/xpressive/xpressive.hpp>
#include <cassert>
#include <chrono>
#include <condition_variable>
#include <future>
#include <iostream>
#include <memory>
#include <mutex>
#include <string>
#include <thread>

#include "../include/utils.hh"
#include "../include/utils_shmid.hh"
#include "../include/utils_string.hh"
#include "../include/utils_timeout.hh"
#include "../include/utils_odbc.hh"
#include "../include/utils_ini_v2.hh"
#include "../include/utils_coverage_of_errmsg.hh"
#include "../include/utils_network.hh"
#include "../include/colorful_testcase.hh"
#include "../include/debug_helper.hh"
#include "../include/utils_coverage_of_errmsg.hh"
#include <boost/xpressive/xpressive.hpp>

#define FAST_ROUGH_MODE
#define BOOST_STACKTRACE_USE_ADDR2LINE
#include <boost/stacktrace.hpp>

unsigned char *get_afl_area_ptr();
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

std::vector<std::string> split_tecase_into_statement(char const *buf, int len,
                                                     char splitter = '\0');
bool check_reset_script_in_config_map(const UtilsConfigMap::ConfigMap & config_map);

int main(int argc, char **argv, char **envp) {
    
    if (argc < 2) {
        std::cerr << "Please set $1 as ODBC Data Source Name." << endl;
        exit(1);
    }

    set_debug_verbose_level(SQLSIM_DEBUG_LEVEL());

    if (SQLSIM_DEBUG) {
        for (char **env = envp; *env != 0; env++) {
            char *thisEnv = *env;
            std::cerr << thisEnv << std::endl;
        }
    }

    auto dsn = string(argv[1]);

    int shmid = UtilsShmid::create_shm_space(get_afl_map_size());
    {
        std::ofstream of("/tmp/wait_for_shmid");
        assert(of);
        of << shmid;
    }
    void *sub_shm_ptr = UtilsShmid::get_ptr_by_shmid(shmid);

    __AFL_INIT();

    srand(getpid() * time(0));

    static UtilsODBC::ShellManager shell;
    static UtilsConfigMap::ConfigMap odbc_config_map;

    auto ini_parser = UtilsIni_v2::IniParser(getfilecontent("/root/.odbc.ini"));

    LOG_(1) << "odbc dsn args: ";

    auto extra_arg_count = argc - 2;

    for (int i = 1; i <= extra_arg_count; ++ i) {
        string replace_source = "$" + std::to_string(i);
        string replace_target = string(argv[1 + i]);

        ini_parser.replace_substr_in_values(replace_source, replace_target);

        LOG_(1) << replace_source << "=" << replace_target << ",";
    }

    LOG_(1) << std::endl;

    odbc_config_map = ini_parser.get_sub_map_by_prefix(dsn + ".");

    const char *buf = (const char *)__AFL_FUZZ_TESTCASE_BUF;

    MultiprocessWithTimeout *process = NULL;

    while (true) {
        for (int reset_level = 0; reset_level <= 4; ++reset_level) {
            if (reset_level == 0 ||
                (reset_level > 0 &&
                 odbc_config_map.count(ODBC_KEY_RESET_SCRIPT(reset_level)))) {
                if (odbc_config_map[ODBC_KEY_RESET_TIMEOUT(reset_level)] ==
                    "") {
                    odbc_config_map[ODBC_KEY_RESET_TIMEOUT(reset_level)] =
                        "1000";
                    LOG_(1)
                        << "[WARN] The timeout of reset level " << reset_level
                        << " is undefined. set 1000ms as default." << std::endl;
                }
            } else {
                continue;
            }

            auto init_func = [reset_level]() -> std::string {

                LOG_(1) << "[INFO] Subprocess init. " << endl;

                if (reset_level > 0) {
                    auto reset_script =
                        odbc_config_map[ODBC_KEY_RESET_SCRIPT(reset_level)];
                    my_system(reset_script.c_str());
                }
                
                LOG_(1) << "[INFO] Prepare to create client. " << endl;
                
                UtilsODBC::init_shell_manager(odbc_config_map, shell, false);
                
                LOG_(1) << "[INFO] Client create success. " << endl;

                bool is_success = shell.reset_db_with_success_check();

                LOG_(1) << "[INFO] Client reset success? " << is_success << endl;

                if (is_success) {
                    return "success";
                } else {
                    return "";
                }
            };

            auto loop_func = [](std::string testcase_ser) -> std::string {
                stringstream instr(testcase_ser);
                std::vector<std::string> stmts;

                try {
                    boost::archive::text_iarchive inf(instr);
                    inf >> stmts;
                } catch (boost::archive::archive_exception const &e) {
                    std::cerr << __FILE__ << ", line " << __LINE__ << std::endl;
                    throw e;
                }

                bool is_server_crash = false;

                for (const auto &stmt : stmts) {
                    std::string errmsg;
                    std::vector<std::string> query_result;
                    shell.exe_with_result(stmt, errmsg, query_result);
                }

                // is_server_crash |= !check_server_alive(client);

                if (is_server_crash) {
                    return "crash";
                } else {
                    // if (!reset_DBMS_level1(client)) {
                    //     return "reset_failed";
                    // }

                    if (!shell.reset_db_with_success_check()) {
                        return "reset_failed";
                    }


                    return "success";
                }
            };

            process = new MultiprocessWithTimeout(init_func, loop_func);

            std::string exe_result;
            bool is_success;
            std::string reason;
            int reset_timeout = std::stoi(odbc_config_map[ODBC_KEY_RESET_TIMEOUT(reset_level)]);

            process->start_init();
            process->wait_with_timeout(
                reset_timeout, exe_result,
                is_success, reason);

            if (is_success && exe_result == "success") {
                break;
            } else {
                delete process;
                process = NULL;
            }
        }

        if (process == NULL) {
            std::cerr << "warning: every reset level failed! Try reset the "
                         "next cycle."
                      << std::endl;
            continue;
        } else {
            break;
        }
    }

    while (__AFL_LOOP(10000)) {
        int len = __AFL_FUZZ_TESTCASE_LEN;

        auto testcase_content = string(buf, len);
        
        auto stmts = split_tecase_into_statement(buf, len);
        if (stmts.size() == 1) {
            stmts.clear();
            split_statements_smart(testcase_content, stmts);
        }

        std::stringstream str;
        try {
            boost::archive::text_oarchive of(str);
            of << stmts;
        } catch (boost::archive::archive_exception const &e) {
            std::cerr << __FILE__ << ", line " << __LINE__ << std::endl;
            throw e;
        }

        std::string exe_result;
        bool is_success;
        std::string reason;

        memset(sub_shm_ptr, 0, get_afl_map_size());

        process->start_loop(str.str());
        process->wait_with_timeout(SQLSIM_TIMEOUT_MS(), exe_result, is_success,
                                   reason);

        memcpy(get_afl_area_ptr(), sub_shm_ptr, get_afl_map_size());

        if (is_success && exe_result == "crash") {
            process->kill();
            abort();
        } else if (is_success && exe_result == "success") {
            continue;
        } else if (is_success && exe_result == "reset_failed") {
            process->kill();
            if (odbc_config_map["PortToCheck"] != "") {
                auto port_number = stoi(odbc_config_map["PortToCheck"]);
                LOG_(1) << "Check Port: " << port_number << std::endl;
                if (check_port_free(port_number) == 0) {
                    ++*(get_afl_area_ptr() + (rand() % get_afl_map_size()));
                    abort();
                }
            }
            __AFL_COVERAGE_DISCARD();
            exit(88);
        } else if (!is_success) {
            // // timeout?
            process->kill();
            if (odbc_config_map["PortToCheck"] != "") {
                auto port_number = stoi(odbc_config_map["PortToCheck"]);
                LOG_(1) << "Check Port: " << port_number << std::endl;
                if (check_port_free(port_number) == 0) {
                    ++*(get_afl_area_ptr() + (rand() % get_afl_map_size()));
                    abort();
                }
            }
            __AFL_COVERAGE_DISCARD();
            exit(88);

            // process->kill();
            // abort();
        }
    }

    return 0;
}

std::vector<std::string> split_tecase_into_statement(char const *buf, int len,
                                                     char splitter) {
    char *cur_stmt, *next_stmt = (char *)buf;

    std::vector<std::string> stmts;

    while (true) {
        cur_stmt = next_stmt;

        if (cur_stmt == (char *)buf + len) {
            // no more statement.
            break;
        }

        for (; next_stmt < (char *)buf + len && *next_stmt != splitter;
             ++next_stmt)
            ;
        if (next_stmt < (char *)buf + len) {
            ++next_stmt;
        }

        // __AFL_COVERAGE_ON();
        stmts.push_back(std::string(cur_stmt, next_stmt));
    }

    return stmts;
}