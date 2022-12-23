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

#include "../include/utils_string.hh"
#include "../include/utils_odbc.hh"
#include "../include/utils_coverage_of_errmsg.hh"
#include <boost/xpressive/xpressive.hpp>

#define FAST_ROUGH_MODE
#define BOOST_STACKTRACE_USE_ADDR2LINE
#include <boost/stacktrace.hpp>

void print_bt() {
    std::cout << boost::stacktrace::stacktrace() << std::endl;
}

static void handler(int sig, siginfo_t *dont_care, void *dont_care_either) {
    print_bt();
    kill(getpid(), SIGTERM);
}

void init_sig_handler() {
    struct sigaction sa;

    memset(&sa, 0, sizeof(struct sigaction));
    sigemptyset(&sa.sa_mask);

    sa.sa_flags = SA_NODEFER;
    sa.sa_sigaction = handler;

    sigaction(SIGSEGV, &sa, NULL);
    sigaction(SIGFPE, &sa, NULL);
    sigaction(SIGABRT, &sa, NULL);
}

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

int main(int argc, char **argv) {
    if (argc != 2) {
        std::cerr << "Please set $1 as ODBC Data Source Name." << endl;
        exit(1);
    }

    set_debug_verbose_level(0);

    auto dsn = string(argv[1]);

    __AFL_INIT();

    init_sig_handler();

    srand(getpid() * time(0));

    UtilsODBC::ShellManager shell;

    UtilsODBC::init_shell_manager(dsn, shell, false);
    
    shell.m_reset_db_fast_mode = false;
    shell.reset_db();
    shell.m_reset_db_fast_mode = true;

    shell.m_reset_db_fast_mode = true;
    shell.m_rename_case_mode = true;

#ifndef FAST_ROUGH_MODE
    shell.m_reset_db_fast_mode = false;
    shell.m_rename_case_mode = false;
#endif

    const char * buf = (const char *) __AFL_FUZZ_TESTCASE_BUF;
    int x = get_afl_map_size();
    int loop_count = 10000;

    while (__AFL_LOOP(loop_count)) {
        int len = __AFL_FUZZ_TESTCASE_LEN;

        string content(buf, len);

        DBMSMsgInst msg_inst(content, get_afl_map_size());
        auto area_ptr = get_afl_area_ptr();
        auto msg_handler = [&](const string &msg) {
            if (shell.errmsg_mining_rule.empty()) {
                // empty mining rule: use DBMSMsgInst.
                auto inst_ids = msg_inst.msg_to_inst_ids(msg);
                for (auto inst_id : inst_ids) {
                    ++*(area_ptr + inst_id);
                }
            } else {
                // existing mining rule: use boost regex.
                auto errmsg_after_mining = boost::xpressive::regex_replace(
                    msg, shell.errmsg_mining_rule_regex, "");
                auto hash_v = UtilsString::hash_str(UtilsString::string_to_one_line(errmsg_after_mining));
                ++ *(area_ptr + (hash_v % get_afl_map_size()));
                if (SQLSIM_DEBUG) {
                    std::cerr
                        << "\n[errmsg mining] "
                        << UtilsString::string_to_one_line(errmsg_after_mining)
                        << " [hash v] " << hash_v % get_afl_map_size() << endl;
                }
            }
        };

// logic error version.
// shell.exe_testcase(content, msg_handler);

        vector<string> stmts;
        split_statements_smart(content, stmts);
        
        for (const auto & stmt : stmts) {
            std::string errmsg;
            std::vector<std::string> query_result;
            shell.exe_with_result(stmt, errmsg, query_result);
            msg_handler(errmsg);
        }

        shell.reset_db();
    }

    for (;;); // some driver may throw error when exist program.
    // use timeout instead.

    return 0;
}
