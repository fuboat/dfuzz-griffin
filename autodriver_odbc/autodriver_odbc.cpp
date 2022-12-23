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
#include <map>
#include "../include/sqlsim_interface.hh"

#include <string.h>
#ifndef CLIENT_NEW_HH
#define CLIENT_NEW_HH

#include <string>
#include <vector>
#include <stdbool.h>

extern std::function<void(std::string)> FUNC_handle_error_message;

void client_new_init();
bool create_client_new(void * & client);

// return false when crashed during running this statement.
// you can also call abort() when you know the server is crashed.
// if the DBMS is embedded (such as sqlite), then just run the stmt, and return true.
bool run_one_statement_new(void * client, std::string const & stmt);
void delete_client_new(void * client);

bool reset_DBMS_level1(void * & client);              // reset database and do not break current client.
bool reset_DBMS_level2(void * & client);              // reset database level 1. for example, drop current database and create new one.
bool reset_DBMS_level3(void * & client);              // reset database level 2. for example, kill current database process and restart.
bool reset_DBMS_level4(void * & client);              // reset database level 3. for example, kill database process, clean related files, reinit and restart.
bool check_server_alive(void * & client);
int get_reset_DBMS_level1_timeout();
int get_reset_DBMS_level2_timeout();
int get_reset_DBMS_level3_timeout();
int get_reset_DBMS_level4_timeout();
bool client_support_cross_thread();

unsigned char * get_afl_area_ptr();
unsigned int get_afl_map_size();
#endif
// #include "../include/client_new_ext.hh"

#pragma clang optimize off
#pragma GCC optimize("O0")

/* this lets the source compile without afl-clang-fast/lto */
#ifndef __AFL_FUZZ_TESTCASE_LEN

extern unsigned char __afl_area_ptr[1];
extern unsigned int __afl_map_size;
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

#define SQLSIM_CHECK_PORT getenv("SQLSIM_CHECK_PORT")
#define SQLSIM_TARGET_ENV getenv("SQLSIM_TARGET_ENV")
#define DEBUG_MODE        getenv("SQLSIM_DEBUG")
#define SQLSIM_TIMEOUT_MS getenv("SQLSIM_TIMEOUT_MS")
#define DISABLE_TIMEOUT   getenv("SQLSIM_DISABLE_TIMEOUT")
#define ERROR_CODE_MODE   getenv("SQLSIM_ERROR_CODE_MODE")
#define OUTPUT_RESULT     getenv("SQLSIM_OUTPUT_RESULT")

__AFL_COVERAGE();
__AFL_FUZZ_INIT();

void reset_randomly(void *&client)
{
    {
        srand(time(0));

        auto rnd_value = rand();

        if (rnd_value % 5000 == 0)
        {
            reset_DBMS_level4(client);
        }
        else if (rnd_value % 1000 == 0)
        {
            reset_DBMS_level3(client) ||
                reset_DBMS_level4(client);
        }
        else if (rnd_value % 10 == 0)
        {
            reset_DBMS_level2(client) ||
                reset_DBMS_level3(client) ||
                reset_DBMS_level4(client);
        }
    }
}

static int debug_mode = 0;
static int error_code_mode = 0;
static int timeout_ms = 0;
static int check_port = -1;

std::vector<std::string> split_tecase_into_statement(char const * buf, int len, char splitter = '\0') {

    char * cur_stmt, * next_stmt = (char *) buf;

    std::vector<std::string> stmts;

    while (true) {

        cur_stmt = next_stmt;

        if (cur_stmt == (char *)buf + len) {
            // no more statement.
            break;
        }

        for (; next_stmt < (char *)buf + len && *next_stmt != splitter; ++next_stmt);
        if (next_stmt < (char *)buf + len) {
            ++next_stmt;
        }

        // __AFL_COVERAGE_ON();
        stmts.push_back(std::string(cur_stmt, next_stmt));
    }

    return stmts;

}

extern std::function<void(std::string)> FUNC_handle_error_message_default;

std::vector<std::string> get_list_result_with_errmsg(void * client, std::string const &stmt, std::string & errmsg);

// you should make sure the client is usable before this call.
void run_testcase(void * &client, char const * buf, int len) {

    auto stmts = split_tecase_into_statement(buf, len);
    
    std::vector<int> is_success;

    if (stmts.size() == 1) {
        stmts = split_tecase_into_statement(buf, len, ';');
    }

    std::vector<std::string> stmts_new;
    std::string errmsg;

    for (auto const & stmt : stmts) {
        if (stmt.length() < 100) {
            stmts_new.push_back(stmt);
        }
    }

    stmts = stmts_new;

    for (const auto & stmt : stmts) {
        get_list_result_with_errmsg(client, stmt, errmsg);
    }

    if (error_code_mode) {
        FUNC_handle_error_message = FUNC_handle_error_message_default;
    }

    for (const auto & stmt : stmts) {
        auto results = get_list_result_with_errmsg(client, stmt, errmsg);

        std::string stmt_no_newline;

        for (auto c : stmt) {
            if (c != '\n' && c != '\r') {
                stmt_no_newline.push_back(c);
            } else {
                stmt_no_newline += "\\n";
            }
        }

        if (!stmt.empty()) {
            OUTPUT_RESULT && std::cout << "[stmt]: " << stmt_no_newline << std::endl;
        }

        if (!errmsg.empty()) {
            is_success.push_back(false);
            OUTPUT_RESULT && std::cout << "[error]: " << errmsg << std::endl;
        } else {
            is_success.push_back(true);
        }

        if (!results.empty()) {
            OUTPUT_RESULT && std::cout << "[result]: ";
            for (auto const & result : results) {
                OUTPUT_RESULT && std::cout << result << ",";
            }

            OUTPUT_RESULT && std::cout << std::endl;
        }

        OUTPUT_RESULT && std::cout << std::endl;
    }

    if (error_code_mode) {
        FUNC_handle_error_message = [](std::string){};
    }

    if (!reset_DBMS_level1(client)) {
        if (!check_server_alive(client)) {
            abort();
        } else {
            for (;;);
        }
    }

    bool err_occur = false;

    for (int i = 0; i < (int) stmts.size(); ++ i) {
        auto const & stmt = stmts[i];
        auto succ = is_success[i];

        if (succ) {
            auto results = get_list_result_with_errmsg(client, stmt, errmsg);

            if (!errmsg.empty()) {
                err_occur = true;
                break;
            }
        }
    }

    if (!reset_DBMS_level1(client)) {
        if (!check_server_alive(client)) {
            abort();
        } else {
            for (;;)
                ;
        }
    }

    if (err_occur) {
        // std::cout << "*** ERROR OCCUR !!! ***" << std::endl;

        int l = -1, r = (int) stmts.size();

        while (l + 1 < r) {
            // printf("[BSEARCH] binary search: [l = %d, r = %d]\n", l, r);

            int mid = (l + r) >> 1;

            bool err_occur = false;

            for (int i = 0; i < (int) stmts.size(); ++ i) {
                auto const & stmt = stmts[i];
                auto succ = is_success[i];

                if (succ || i <= mid) {
                    auto results = get_list_result_with_errmsg(client, stmt, errmsg);
                    if (succ && !errmsg.empty()) {
                        err_occur = true;
                        break;
                    }
                }
            }

            if (!reset_DBMS_level1(client)) {
                if (!check_server_alive(client)) {
                    abort();
                } else {
                    for (;;)
                        ;
                }
            }

            if (err_occur) {
                l = mid;
            } else {
                r = mid;
            }
        }

        assert(r < (int) stmts.size());
        std::cout << "[FUCK STMT]: " << stmts[r] << std::endl;
    }

    if (!reset_DBMS_level1(client)) {
        if (!check_server_alive(client)) {
            abort();
        } else {
            for (;;)
                ;
        }
    }
}

static int check_port_free2(int port) {
int portno     = port;
    char *hostname = "localhost";
 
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
 
    bzero((char *) &serv_addr, sizeof(serv_addr));
    serv_addr.sin_family = AF_INET;
    bcopy((char *)server->h_addr,
         (char *)&serv_addr.sin_addr.s_addr,
         server->h_length);
 
    serv_addr.sin_port = htons(portno);
    if (connect(sockfd,(struct sockaddr *) &serv_addr,sizeof(serv_addr)) < 0) {
      close(sockfd);
        return 0;
    } else {
      close(sockfd);
        return -1;
    }
}

static void *client = NULL, * client1 = NULL, * client2 = NULL, * client3 = NULL, * client4 = NULL;
static unsigned char *buf;
static int len;

// return true when timeout
// the timeout thread will be detached.
static bool run_function_with_timeout(std::function<void(void)> const & func, int ms) {

    if (debug_mode) {
        std::cerr << "task start (time limit: " << ms << "ms)." << std::endl;
    }

    static std::vector<std::thread> threads;
    static std::vector<std::future<void> > futures;

    threads.push_back(std::thread(func));
    futures.push_back(std::async(std::launch::async, &std::thread::join, &threads.back()));

    if (debug_mode) {
        std::cerr << "future object struct." << std::endl;
    }

    if (futures.back().wait_for(std::chrono::milliseconds(ms)) == std::future_status::timeout) {
        // timeout.
        // client status / server status broken.
        // end this process.

        if (debug_mode) {
            std::cerr << "task timeout ("<< ms << "ms)." << std::endl;
        }

        // threads.back().detach();

        if (debug_mode) {
            std::cerr << "thread detach finished."<< std::endl;
        }
        
        return true;
    }
    else {
        // do nothing.

        if (debug_mode) {
            std::cerr << "task not timeout." << std::endl;
        }

        return false;
    }
}

auto try_level1 = []()
{ client1 = NULL; create_client_new(client1); if (!reset_DBMS_level1(client1)) client1 = NULL; };
auto try_level2 = []()
{ client2 = NULL; if (!reset_DBMS_level2(client2)) client2 = NULL; };
auto try_level3 = []()
{ client3 = NULL; if (!reset_DBMS_level3(client3)) client3 = NULL; };

std::function<void(std::string)>  FUNC_handle_error_message_default = [](std::string message)
{

    long hash_value = 0;

    for (auto c : message)
    {
        hash_value = (hash_value * 255 + (int)c) % 1000000007;
    }

    ++get_afl_area_ptr()[hash_value % get_afl_map_size()];
};

void do_fuzz() {

    // init srand.
    // avoid same random number during different fuzzing target process.

    srand((unsigned) time(NULL) * getpid());

    if (client_support_cross_thread()) {
        do {
            std::cerr << "try level 1." << std::endl;
            if (!run_function_with_timeout(try_level1, get_reset_DBMS_level1_timeout()) && client1) { client = client1; break; }
            std::cerr << "try level 2." << std::endl;
            if (!run_function_with_timeout(try_level2, get_reset_DBMS_level2_timeout()) && client2) { client = client2; break; }
            std::cerr << "try level 3." << std::endl;
            if (!run_function_with_timeout(try_level3, get_reset_DBMS_level3_timeout()) && client3) { client = client3; break; }
            // std::cerr << "try level 4." << std::endl;
            // if (!run_function_with_timeout([&]() { reset_DBMS_level4(client4); }, get_reset_DBMS_level4_timeout()) && client4) { client = client4; break; }

            // start server failed.
            kill(0, SIGKILL);
        } while (0);
    } else {
        do {
            std::cerr << "try level 1." << std::endl;
            if (!run_function_with_timeout(try_level1, get_reset_DBMS_level1_timeout()) && client1) { client = client1; break; }
            std::cerr << "level1 failed. try level 2." << std::endl;
            if (!run_function_with_timeout(try_level2, get_reset_DBMS_level2_timeout()) && client2) { client = client2; break; }
            std::cerr << "try level 3." << std::endl;
            if (!run_function_with_timeout(try_level3, get_reset_DBMS_level3_timeout()) && client3) { client = client3; break; }
            // std::cerr << "try level 4." << std::endl;
            // if (!run_function_with_timeout([&]() { reset_DBMS_level4(client4); }, get_reset_DBMS_level4_timeout()) && client4) { client = client4; break; }

            // start server failed.
            kill(0, SIGKILL);
        } while (0);

        client = client1 = client2 = client3 = NULL;

        do {
            try_level1(); if (client1) { client = client1; break; }
            try_level2(); if (client2) { client = client2; break; }
            try_level3(); if (client3) { client = client3; break; }
            kill(0, SIGKILL);
        } while (0);
    }

    assert(client != NULL);

    // bool will_end = false;

    int round_flags = 0;

    if (DISABLE_TIMEOUT == NULL) {
        raise(SIGSTOP);
    }

    while (__AFL_LOOP(100000)) {

        // if (will_end) {
        //     kill(getpid(), SIGKILL);
        // }

        len = __AFL_FUZZ_TESTCASE_LEN;

        static auto thread_func = []() {
            run_testcase(client, (char *) buf, len);       
        };

        if (client_support_cross_thread()) {
            if (run_function_with_timeout(thread_func, timeout_ms)) {
                kill(0, SIGKILL);
            }
        } else {
            if (debug_mode) {
                std::cerr << "task start in while AFL_LOOP (time limit: " << timeout_ms << "ms)."
                          << std::endl;
            }

            // std::thread t([round_flags]() {

            //     int cur_flag = round_flags;

            //     std::this_thread::sleep_for(
            //         std::chrono::milliseconds(timeout_ms));

            //     // timeout.
            //     if (round_flags == cur_flag) {
            //         if (debug_mode) {
            //             std::cerr << "task timeout (" << timeout_ms << "ms)."
            //                       << std::endl;
            //         }

            //         kill(0, SIGKILL);
            //     }
            // });

            // t.detach();

            thread_func();

            ++ round_flags;

            if (debug_mode) {
                std::cerr << "task not timeout.\n" << std::endl;
            }
        }
    }

}

int sp_fork() {
  int ppid = getpid();
  int pid = fork();

  if (pid == -1) {
    exit(1);
  }

  if (pid == 0) {

    int r = prctl(PR_SET_PDEATHSIG, SIGKILL);

    if (r == -1 || getppid() != ppid) { kill(getpid(), SIGKILL); }

    return 0;
  } else {
    return pid;
  }
}

static bool extract_and_set_env(char *env_str);

pid_t child_pid;
int child_timeout;

void alarm_handler(int) {

  fprintf(stderr, "alarm ... alarm ...\n");

  if (child_pid > 0) {
    child_timeout = 1;
    kill(child_pid, SIGKILL);
  }
  
}

int main(int argc, char **argv)
{

    if (SQLSIM_CHECK_PORT != NULL) {
        check_port = atoi(SQLSIM_CHECK_PORT);
        fprintf(stderr, "set check port = %d\n", check_port);
    }

    if (SQLSIM_TIMEOUT_MS != NULL) {
        timeout_ms = atoi(SQLSIM_TIMEOUT_MS);
    }
    else {
        std::cerr << "Please set $SQLSIM_TIMEOUT_MS. " << std::endl;
        abort();
    }

    if (DEBUG_MODE != NULL) {
        debug_mode = 1;
    }

    if (ERROR_CODE_MODE != NULL) {
        error_code_mode = 1;
    }

    if (error_code_mode) {

    }

    client_new_init();

    __AFL_INIT();

    fprintf(stderr, "AFL init.\n");

    buf = __AFL_FUZZ_TESTCASE_BUF;

    // __AFL_LOOP(100000);

    if (DISABLE_TIMEOUT) {
        timeout_ms = 214748364;
        do_fuzz();
        return 0;
    }

    int pid = sp_fork();
    bool is_first_stop = true;

    if (pid == 0) {

        setsid();
        do_fuzz();
        kill(0, SIGKILL);

    } else {

        child_timeout = 0;
        child_pid = 0;

        while (true) {

            int status;

            fprintf(stderr, "start waitpid.\n");

            if (waitpid(pid, &status, WUNTRACED) >= 0) {
                
                fprintf(stderr, "finish waitpid.\n");

                static struct itimerval it_zero;

                it_zero.it_value.tv_sec = 0;
                it_zero.it_value.tv_usec = 0;

                setitimer(ITIMER_REAL, &it_zero, NULL);

                if (child_timeout) {
                        fprintf(stderr, "child signal = sigalarm (timeout).\n");

                        // __AFL_COVERAGE_SKIP();

                        // timeout.

                        if (check_port != -1) {
                            // if SQLSIM_CHECK_PORT is enabled,
                            // check_port here.

                            fprintf(stderr,
                                    "check port mode. port = %d, check result "
                                    "= %d\n",
                                    check_port, check_port_free2(check_port));

                            if (check_port_free2(check_port) == 0) {

                                // port is free?
                                // server is down !!!
                                abort();
                            }
                        }

                        __AFL_COVERAGE_SKIP();

                        break;
                }

                child_pid = 0;
                child_timeout = 0;

                if (debug_mode) {
                    fprintf(stderr, "get child signal.\n");
                }

                if (WIFSIGNALED(status)) {
                    
                    if (WTERMSIG(status) == SIGKILL) {

                        fprintf(stderr, "child signal = sigkill.\n");

                        // __AFL_COVERAGE_SKIP();

                        // timeout.

                        if (check_port != -1) {
                            // if SQLSIM_CHECK_PORT is enabled,
                            // check_port here.

                            fprintf(stderr,
                                    "check port mode. port = %d, check result "
                                    "= %d\n",
                                    check_port, check_port_free2(check_port));

                            if (check_port_free2(check_port) == 0) {

                                // port is free?
                                // server is down !!!
                                abort();
                            }
                        }

                        __AFL_COVERAGE_SKIP();

                        break;
                    } else if (WTERMSIG(status) == SIGABRT) {

                        fprintf(stderr, "child signal = sigabrt.\n");

                        // crash.
                        abort();
                    } else {
                        // other crash?
                        // maybe the client has bug.
                        // maybe the driver written by user has bug.
                        // maybe the DBMS is embedded, and the "server" crashed.

                        // any way, abort() here to record the testcase.
                        abort(); 
                    }

                    break;
                }

                if (WIFSTOPPED(status)) {

                    // child stop.
                    // we also need to stop to report to afl-fuzz.

                    if (check_port != -1) {
                        // if SQLSIM_CHECK_PORT is enabled,
                        // check_port here.

                        if (debug_mode) {
                            fprintf(stderr,
                                    "check port mode. port = %d, check result "
                                    "= %d\n",
                                    check_port, check_port_free2(check_port));
                        }

                        if (check_port_free2(check_port) == 0) {
                            // port is free?
                            // server is down !!!
                            abort();
                        }
                    }

                    fprintf(stderr, "child signal = sigstop. will raise sigstop to self.\n");

                    // __AFL_LOOP(100000);

                    if (!is_first_stop) {
                        raise(SIGSTOP);
                    } else {
                        is_first_stop = false;
                    }
                    // when we be continued, we also need to continue our child.

                    fprintf(stderr, "self get sigcont already. send sigcont to child.\n");

                    kill(pid, SIGCONT);

                    fprintf(stderr, "self resumed.\n");

                    // set timeout to child.

                    static struct itimerval it;
                    it.it_value.tv_sec = timeout_ms / 1000;
                    it.it_value.tv_usec = timeout_ms % 1000 * 1000;

                    child_pid = pid;
                    child_timeout = 0;

                    auto old = signal(SIGALRM, alarm_handler);
                    setitimer(ITIMER_REAL, &it, NULL);

                    fprintf(stderr, "[PROCESS level timeout] %d ms.\n", timeout_ms);

                    continue;
                }

                fprintf(stderr, "unknown child signal.\n");

                break;
            }

            fprintf(stderr, "error waitpid.\n");

            break;
        }

        kill(pid, SIGKILL);
    }

    return 0;
}
