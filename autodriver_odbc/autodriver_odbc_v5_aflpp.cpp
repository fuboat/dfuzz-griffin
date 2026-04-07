#include <iostream>
#include <iterator>
#include <boost/program_options.hpp>
#include <exception>
#include <fstream>
#include <string>

struct AutodriverConfig {

    // static const char * argname_SQLSIM_DEBUG;

    AutodriverConfig() {
        namespace po = boost::program_options;
        
        po::options_description desc("Allowed options");
        desc.add_options()
        ("help",                        "Print usage.")
        ("SQLSIM_DEBUG",                "Whether to enable the debug information of SQLSIM.")
        ("SQLSIM_DEBUG_LEVEL",          "value range: 0-5. ODBC debug info level.")
        ("SQLSIM_SHMID_OUTPUT_PATH",    "Output subshmid to a certain path. default is /tmp/wait_for_shmid.")
        ("__AFL_SHM_ID",                "The shmid to use.")
        ("SQLSIM_TIMEOUT_MS",           "Timeout of each testcase.")
        ("SQLSIM_TESTCASE_OUTPUT_PATH", "Path of testcase when running. Recommand you to output testcases to the log file of DBMS.")
        ("SQLSIM_PLUGIN_LIBRARY",       "The plugin of sqlsim to use.")
        ("SQLSIM_SHMID_VALUE",          "Specify the shmid to use.")
        ("SQLSIM_METADATA_ENABLE",      "Whether to insert meta query during running stmts. It could be used to test the speed of meta queries.")
        ("SQLSIM_METADATA_PERSISTENT",  "Metadata query and persistent it.")
        ("SQLSIM_POSTGRES_URI",         "the uri to persistent pg library.")
        ("SQLSIM_CLEAN_ENV_DRIVER",     "the env variables to clean. For example, export SQLSIM_CLEAN_ENV='LD_PRELOAD LD_LIBRARY_PATH'.")
        ("SQLSIM_DISABLE_INTERNAL_SHM", "disable the internal shm?")
        ("SQLSIM_RUN_CASES_IN_DIR",     "Run testcases in directories one by one; the order is the sort of their name.")
        ("SQLSIM_AFL_LOOP_COUNT",       "The afl loop count value to use. It controls that how many test cases to run with a shellManager.")
        ("SQLSIM_LOG_ERROR_MSG_PATH",   "The path to save log error msg. With the error message, we can analysis the syntactic errors and semantic errors. Only work when SQLSIM_METADATA_PERSISTENT not set.")
        ("SQLSIM_ONLY_FIRST_STMT",      "Only execute the first stmt in each test cases")
        ("SQLSIM_BITMAP_ONEZERO_ONLY",  "Make the shm bitmap becomes 0/1 only");
    }
};

// const char * AutodriverConfig::argname_SQLSIM_DEBUG = "SQLSIM_DEBUG";

auto env_SQLSIM_DEBUG_LEVEL =           getenv("SQLSIM_DEBUG_LEVEL");
auto env_SQLSIM_SHMID_OUTPUT_PATH =     getenv("SQLSIM_SHMID_OUTPUT_PATH");
auto env___AFL_SHM_ID =                 getenv("__AFL_SHM_ID");
auto env_SQLSIM_TESTCASE_OUTPUT_PATH =  getenv("SQLSIM_TESTCASE_OUTPUT_PATH");
auto env_SQLSIM_DEBUG =                 getenv("SQLSIM_DEBUG");
auto env_SQLSIM_TIMEOUT_MS =            getenv("SQLSIM_TIMEOUT_MS");
auto env_SQLSIM_SHMID_VALUE =           getenv("SQLSIM_SHMID_VALUE");
auto env_SQLSIM_METADATA_ENABLE =       getenv("SQLSIM_METADATA_ENABLE");
auto env_SQLSIM_METADATA_PERSISTENT =   getenv("SQLSIM_METADATA_PERSISTENT");
auto env_SQLSIM_POSTGRES_URI =          getenv("SQLSIM_POSTGRES_URI");
auto env_SQLSIM_CLEAN_ENV_DRIVER =      getenv("SQLSIM_CLEAN_ENV_DRIVER");
auto env_SQLSIM_DISABLE_INTERNAL_SHM =  getenv("SQLSIM_DISABLE_INTERNAL_SHM");
auto env_SQLSIM_RUN_CASES_IN_DIR =      getenv("SQLSIM_RUN_CASES_IN_DIR");
auto env_SQLSIM_AFL_LOOP_COUNT =        getenv("SQLSIM_AFL_LOOP_COUNT");
auto env_SQLSIM_LOG_ERROR_MSG_PATH =    getenv("SQLSIM_LOG_ERROR_MSG_PATH");
auto env_SQLSIM_ONLY_FIRST_STMT =       getenv("SQLSIM_ONLY_FIRST_STMT");
auto env_SQLSIM_BITMAP_ONEZERO_ONLY =   getenv("SQLSIM_BITMAP_ONEZERO_ONLY");

#define SQLSIM_TIMEOUT_MS() \
    (env_SQLSIM_TIMEOUT_MS ? atoi(env_SQLSIM_TIMEOUT_MS) : 1000)

#define ODBC_KEY_RESET_SCRIPT(reset_level) \
    ("ResetScriptLevel" + std::to_string(reset_level))

#define ODBC_KEY_RESET_TIMEOUT(reset_level) \
    ("ResetTimeoutLevel" + std::to_string(reset_level))

#define SQLSIM_DEBUG env_SQLSIM_DEBUG
#define SQLSIM_DEBUG_LEVEL() \
    (env_SQLSIM_DEBUG_LEVEL? atoi(env_SQLSIM_DEBUG_LEVEL) : 0)
#define SQLSIM_SHMID_OUTPUT_PATH env_SQLSIM_SHMID_OUTPUT_PATH
#define SHMID_OUTPUT_PATH() (SQLSIM_SHMID_OUTPUT_PATH?  SQLSIM_SHMID_OUTPUT_PATH : "/tmp/wait_for_shmid")
#define GET_AFL_SHM_ID() (env___AFL_SHM_ID? atoi(env___AFL_SHM_ID) : -1)
#define SQLSIM_TESTCASE_OUTPUT_PATH env_SQLSIM_TESTCASE_OUTPUT_PATH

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
#include <boost/algorithm/string/replace.hpp>
#include <boost/format.hpp>
#include <cassert>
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
#include "../include/utils_linux.hh"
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

std::vector<std::string> split_testcase_into_statement(char const *buf, int len,
                                                     char splitter = '\0');
bool check_reset_script_in_config_map(const UtilsConfigMap::ConfigMap & config_map);
int check_port_free(int port);

int main(int argc, char **argv, char **envp) {
    
    if (argc < 2) {
        std::cerr << "Please set $1 as ODBC Data Source Name." << endl;
        exit(1);
    }

    if (env_SQLSIM_CLEAN_ENV_DRIVER != NULL) {
        UtilsLinux::clean_envs(env_SQLSIM_CLEAN_ENV_DRIVER);
    }

    std::cerr << "LD_PRELOAD=";
    std::cerr << (getenv("LD_PRELOAD") == NULL
        ? "(null)"
        : getenv("LD_PRELOAD")) << std::endl;

    set_debug_verbose_level(SQLSIM_DEBUG_LEVEL());

    if (SQLSIM_DEBUG) {
        for (char **env = envp; *env != 0; env++) {
            char *thisEnv = *env;
            std::cerr << thisEnv << std::endl;
        }
    }
 
    auto dsn = string(argv[1]);

    int shmid = -1;
    int port_to_check = -1;

    if (env_SQLSIM_DISABLE_INTERNAL_SHM == NULL && env_SQLSIM_SHMID_VALUE != NULL) {
        shmid = atoi(env_SQLSIM_SHMID_VALUE);
        std::cerr << "Use outside shmid value: " << shmid << std::endl;
    } else if (env_SQLSIM_DISABLE_INTERNAL_SHM == NULL && GET_AFL_SHM_ID() != -1 || SQLSIM_SHMID_OUTPUT_PATH != NULL) {
        shmid = UtilsShmid::create_shm_space(get_afl_map_size());
    } else {
        std::cerr << "We won't create shared memory. REASON: Neither __AFL_SHM_ID nor SQLSIM_SHMID_OUTPUT_PATH is set; or, SQLSIM_DISABLE_INTERNAL_SHM is set. " << std::endl;
        shmid = -1;
    }
    void *sub_shm_ptr = NULL;
    
    if (shmid != -1) {
        sub_shm_ptr = UtilsShmid::get_ptr_by_shmid(shmid);
        std::ofstream of(SHMID_OUTPUT_PATH());
        of << shmid;
        static std::string shmid_str;
        shmid_str = std::to_string(shmid);
        setenv("__AFL_SHM_ID", shmid_str.data(), 1);
        std::cerr << "Griffin internal shmid: " << shmid << std::endl;
        std::cerr << "Shmid output path: " << SHMID_OUTPUT_PATH() << std::endl;
    }

    __AFL_INIT();

    srand(getpid() * time(0));

    static UtilsODBC::ShellManager shell;
    static UtilsConfigMap::ConfigMap odbc_config_map;

    auto ini_parser = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH));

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

    if (odbc_config_map["PortToCheck"] != "") {
        port_to_check = std::stoi(odbc_config_map["PortToCheck"]);
    }

    const char *buf = (const char *)__AFL_FUZZ_TESTCASE_BUF;

    // auto save_log = []() {
    //     if (env_SQLSIM_TESTCASE_OUTPUT_PATH != NULL) {
    //         // backup the griffin log.
    //         auto cmd = boost::format(
    //                        "dir=cp %1%* $(dirname %1%)/$(mktemp -u --suffix "
    //                        "'.log' 'griffin.XXXXXX'); echo '' > %1%") %
    //                    env_SQLSIM_TESTCASE_OUTPUT_PATH;

    //         system(cmd.str().data());
    //     }
    // };

    MultiprocessWithTimeout *process = NULL;
    static FILE * f_testcase_output = NULL;
    static FILE * f_log_error_msg = NULL;

    if (SQLSIM_TESTCASE_OUTPUT_PATH != NULL) {
        f_testcase_output = fopen(SQLSIM_TESTCASE_OUTPUT_PATH, "a");
    }

    if (env_SQLSIM_LOG_ERROR_MSG_PATH != NULL) {
        f_log_error_msg = fopen(env_SQLSIM_LOG_ERROR_MSG_PATH, "a");
    }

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

            LOG_(1) << "[INFO] Reset level = " << reset_level << std::endl;
            if (reset_level > 0) {
                LOG_(1) << "[INFO] Reset script = "
                        << odbc_config_map[ODBC_KEY_RESET_SCRIPT(reset_level)]
                        << std::endl;
            }

            auto init_func = [reset_level, port_to_check]() -> std::string {

                LOG_(1) << "[INFO] Subprocess init. " << endl;

                if (reset_level > 0) {
                    auto reset_script =
                        odbc_config_map[ODBC_KEY_RESET_SCRIPT(reset_level)];
                    if (port_to_check == -1) {
                        // If we do not specify the PortToCheck field, we will save the log when reset database.
                        // save_log();
                    }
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

                // special: SQLSIM_METADATA_PERSISTENT

                if (env_SQLSIM_METADATA_PERSISTENT) {
                    std::string testcase;

                    for (const auto & stmt : stmts) {
                        testcase += stmt;
                        testcase.push_back('\0');
                    }
                    shell.exe_testcase_metadata_persistence_v4(
                        concat_string(stmts));
                } else {

                    for (const auto &stmt : stmts) {
                        std::string errmsg;
                        std::vector<std::string> query_result;

                        // log the stmt
                        if (f_testcase_output != NULL) {
                            fwrite(stmt.data(), stmt.size() + 1, 1,
                                   f_testcase_output);
                            fflush(f_testcase_output);
                        }

                        shell.exe_with_result(stmt, errmsg, query_result, true);

                        if (env_SQLSIM_LOG_ERROR_MSG_PATH != NULL &&
                            f_log_error_msg != NULL) {
                            std::string logstmt = stmt;

                            bool pass = UtilsString::passBlackListAndWhiteList(
                                logstmt, shell.blacklist_regex.get(),
                                shell.whitelist_regex.get());

                            if (pass) {

                                if (errmsg == "") {
                                    errmsg += "[SUCCESS]";
                                }

                                auto content_to_write =
                                    "[SQLSIM LOG] " +
                                    UtilsString::string_to_one_line(errmsg) +
                                    " " +
                                    UtilsString::string_to_one_line(logstmt) +
                                    "\n";

                                fwrite(content_to_write.data(),
                                       content_to_write.size(), 1,
                                       f_log_error_msg);
                                fflush(f_log_error_msg);
                            }
                        }

                        // msg_handler(errmsg);
                        if (env_SQLSIM_METADATA_ENABLE) {
                            Metadata m;
                            shell.get_metadata(m);
                        }

                        if (env_SQLSIM_ONLY_FIRST_STMT) {
                            break;
                        }
                    }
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

    std::vector<string> testsuite;
    std::vector<string> filenames;

    if (env_SQLSIM_RUN_CASES_IN_DIR) {
        std::cerr << "Run case in dir mode." << std::endl;
        FileUtils::get_testsuite(env_SQLSIM_RUN_CASES_IN_DIR, testsuite,
                                 filenames);
    }

    int index = 0;
    int case_len = 0;

    auto loop_condition = [&index, &testsuite, &filenames, &buf, &case_len]() -> bool {
        if (env_SQLSIM_RUN_CASES_IN_DIR) {
            if (index < testsuite.size()) {
                LOG_(0) << "[Run case in dir] current filename: "
                        << filenames[index] << std::endl;
                buf = testsuite[index].data();
                case_len = testsuite[index].length();
                ++ index;
                return true;
            } else {
                return false;
            }
        } else if (env_SQLSIM_AFL_LOOP_COUNT) {
            int afl_loop_count = atoi(env_SQLSIM_AFL_LOOP_COUNT);
            return __AFL_LOOP(afl_loop_count);
        } else {
            return __AFL_LOOP(10000);
        }
    };

    while (loop_condition()) {
        int len =
            env_SQLSIM_RUN_CASES_IN_DIR ? case_len : __AFL_FUZZ_TESTCASE_LEN;

        auto testcase_content = string(buf, len);
        
        // if (f_testcase_output != NULL) {
        //     std::string log_str = testcase_content;
        //     log_str = boost::replace_all_copy(log_str, "\r", "\n[GRIFFIN DEBUG]");
        //     log_str = boost::replace_all_copy(log_str, "\n", "\n[GRIFFIN DEBUG]");
        //     fprintf(f_testcase_output, "[GRIFFIN DEBUG][TESTCASE BEGIN]%s\n[GRIFFIN DEBUG][TESTCASE END]\n", log_str.c_str());
        //     fflush(f_testcase_output);
        // }

        if (f_testcase_output != NULL) {
            fprintf(f_testcase_output, "\n[GRIFFIN DEBUG][TESTCASE BEGIN]\n");
            fwrite(buf, len, 1, f_testcase_output);
            fprintf(f_testcase_output, "\n[GRIFFIN DEBUG][TESTCASE END]\n");
            fflush(f_testcase_output);
        }

        auto stmts = split_testcase_into_statement(buf, len);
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

        if (shmid != -1) {
            memset(sub_shm_ptr, 0, get_afl_map_size());
        }

        if (f_testcase_output != NULL) {
            fprintf(f_testcase_output, "\n[GRIFFIN DEBUG][TESTCASE ONEONE BEGIN]\n");
            fflush(f_testcase_output);
        }
        process->start_loop(str.str());
        process->wait_with_timeout(SQLSIM_TIMEOUT_MS(), exe_result, is_success,
                                   reason);
        if (f_testcase_output != NULL) {
            fprintf(f_testcase_output, "\n[GRIFFIN DEBUG][TESTCASE ONEONE END]\n");
            fflush(f_testcase_output);
        }

        if (shmid != -1) {
            // Copy the subshm bitmap to the AFL bitmap.
            memcpy(get_afl_area_ptr(), sub_shm_ptr, get_afl_map_size());
            if (env_SQLSIM_BITMAP_ONEZERO_ONLY) {
                UtilsShmid::normalize_bytes(get_afl_area_ptr(), get_afl_map_size());
            }
        }

        if (is_success && exe_result == "success") {
            continue;
        } else {
            // The branches below are AFL++-facing control paths. The driver uses
            // abort()/exit(88) to filter meaningless seeds and keep them away
            // from the AFL backend crash signal. They do not mean the DB
            // backend itself has crashed.
            if (is_success && exe_result == "crash") {
                process->kill();
                // save_log();
                abort();
            } else if (!is_success ||
                       (is_success && exe_result == "reset_failed")) {
                process->kill();
                if (port_to_check != -1) {
                    LOG_(1) << "Check Port: " << port_to_check << std::endl;
                    if (check_port_free(port_to_check) == 0) {
                        ++*(get_afl_area_ptr() + (rand() % get_afl_map_size())); // force save all crash.
                        // save_log();
                        abort();
                    }
                }
                if (is_success && exe_result == "reset_failed") {
                    // Driver-side invalid seed: discard coverage and return the
                    // AFL++ crash-exit code without implying a backend crash.
                    // ++*(get_afl_area_ptr() + (rand() % get_afl_map_size()));
                    __AFL_COVERAGE_DISCARD();
                    exit(88);
                }
                if (!is_success && reason != "timeout") {
                    ++*(get_afl_area_ptr() + (rand() % get_afl_map_size()));
                    // exit(88);
                    abort();
                }
                // TODO
                if (!is_success && reason == "timeout") {
                    // Same as above: classify the seed on the driver side,
                    // instead of treating it as a real DB backend crash.
                    __AFL_COVERAGE_DISCARD();
                    exit(88);
                }

                __AFL_COVERAGE_DISCARD();
                exit(88);
            }
        }
    }

    return 0;
}

std::vector<std::string> split_testcase_into_statement(char const *buf, int len,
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

        // __AFL_COVERAGE_ON();
        stmts.push_back(std::string(cur_stmt, next_stmt));

        if (next_stmt < (char *)buf + len) {
            ++next_stmt;
        }
    }

    return stmts;
}


/* return 0 when available */
int check_port_free(int port) {
int portno     = port;
    const char *hostname = "localhost";
 
    int sockfd;
    struct sockaddr_in serv_addr;
    struct hostent *server;
 
    sockfd = socket(AF_INET, SOCK_STREAM, 0);
    if (sockfd < 0) {
        return -1;
    }
    server = gethostbyname(hostname);
 
    if (server == NULL) {
        fprintf(stderr,"ERROR, no such host\n");
        exit(0);
    }
    memset(&serv_addr, 0, sizeof(serv_addr));
    // bzero((char *) &serv_addr, sizeof(serv_addr));
    serv_addr.sin_family = AF_INET;
    memcpy(&serv_addr.sin_addr.s_addr, server->h_addr, server->h_length);
    // bcopy((char *)server->h_addr,
    //      (char *)&serv_addr.sin_addr.s_addr,
    //      server->h_length);

    serv_addr.sin_port = htons(portno);
    if (connect(sockfd,(struct sockaddr *) &serv_addr,sizeof(serv_addr)) < 0) {
      close(sockfd);
        return 0;
    } else {
      close(sockfd);
        return -1;
    }
}
