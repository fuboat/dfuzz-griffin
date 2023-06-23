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
#include <memory.h>

#include "../include/utils_timeout.hh"

using namespace std;

thread_local static pid_t child_pid;
thread_local static int child_timeout;

static void alarm_handler(int) {

  if (child_pid > 0) {
    child_timeout = 1;
    kill(child_pid, SIGKILL);
  }
  
}

static void foo (int bar)
{
    // Nothing.
    return ;
}

bool sqlsim_write_buffer_to_fd(int fd, std::string const& buf) {
    auto buf_length = buf.size();

    if (write(fd, &buf_length, sizeof(buf_length)) != sizeof(buf_length)) {
        return false;
    }

    std::size_t bytes_written = 0;
    std::size_t bytes;
    while ((bytes = write(fd, &buf[bytes_written],
                          buf_length - bytes_written)) > 0) {
        bytes_written += bytes;
    }

    return bytes == 0;
}

bool sqlsim_read_buffer_from_fd(int fd, std::string & buf) {
    std::size_t buf_length;

    if (read(fd, &buf_length, sizeof(buf_length)) != sizeof(buf_length)) {
        return false;
    }

    std::size_t bytes_read = 0, bytes;

    buf.resize(buf_length);

    while ((bytes = read(fd, &buf[bytes_read], buf_length - bytes_read)) > 0) {
        bytes_read += bytes;
    }

    return bytes == 0;
}

void run_function_in_fork_with_timeout_v2(const function<string(void)>& func,
                                          int ms, string& exe_ret,
                                          bool& success, string & reason) {
    int p[2];

    if (pipe(p) == -1) {
        success = false, reason = "pipe failed";
        return ;
    }

    pid_t pid = fork();

    if (pid == -1) {
        success = false, reason = "fork failed";
        return ;
    }

    if (pid == 0) {

        close(p[0]);

        setsid();

        for (int i = 1; i <= 31; ++ i) {
            signal(i, foo);
        }

        string result = func();
        write(p[1], result.data(), result.size());

        kill(getpid(), SIGKILL);
        assert(false);
    }

    close(p[1]);

    int bytes;
    char buf[1024];

    exe_ret.clear();

    thread_local static struct itimerval it;

    it.it_value.tv_sec = ms / 1000;
    it.it_value.tv_usec = ms % 1000 * 1000;

    child_pid = pid;
    child_timeout = 0;
    auto old = signal(SIGALRM, alarm_handler);

    setitimer(ITIMER_REAL, &it, NULL);

    int state;

    while ((bytes = read(p[0], buf, sizeof(buf))) > 0) {
        exe_ret.append(buf, bytes);
    }
    close(p[0]); 

    waitpid(pid, &state, 0);

    it.it_value.tv_sec = 0;
    it.it_value.tv_usec = 0;

    // reset clock
    setitimer(ITIMER_REAL, &it, NULL);

    success = !child_timeout;

    child_pid = 0;
    child_timeout = 0;
    signal(SIGALRM, old);
}

MultiprocessWithTimeout::MultiprocessWithTimeout(
    std::function<std::string(void)> const& init_func,
    std::function<std::string(std::string)> const& loop_func)
    : m_init_func(init_func),
      m_loop_func(loop_func),
      m_status(NOT_INIT),
      m_pid(-1) {}

void MultiprocessWithTimeout::start_init() {
    // std::cerr << __FILE__ << " start_init" << std::endl;

    int p[2], p2[2];
    pipe(p);
    pipe(p2);
    pid_t ppid = getpid();
    pid_t pid = fork();

    if (pid == 0) {

        // std::cerr << __FILE__ << " child process: pid = " << getpid() << std::endl;

        int r = prctl(PR_SET_PDEATHSIG, SIGKILL);

        if (r == -1 || getppid() != ppid) {
            ::kill(getpid(), SIGKILL);
        }

        close(p[0]);
        close(p2[1]);
        setsid();

        for (int i = 1; i <= 31; ++ i) {
            signal(i, foo);
        }

        string result = m_init_func();
        sqlsim_write_buffer_to_fd(p[1], result);
        // // old version
        // write(p[1], result.data(), result.size() + 1);

        while (true) {
            string arg;
            bool success = sqlsim_read_buffer_from_fd(p2[0], arg);

            if (!success) {
                // error with parent process.
                // stop.
                break;
            }

            // // old version
            // char buf[1024];
            // int bytes;

            // // end with '\0'
            // while ((bytes = read(p2[0], buf, sizeof(buf))) > 0) {
            //     arg.append(buf, bytes);
            //     if (arg.back() == '\0') {
            //         arg.pop_back();
            //         break;
            //     }
            // }

            result = m_loop_func(arg);
            sqlsim_write_buffer_to_fd(p[1], result);
            // // old version
            // write(p[1], result.data(), result.size() + 1);
        }

        ::kill(getpid(), SIGKILL);

        assert(false);

        exit(0);
    }

    close(p[1]);
    close(p2[0]);

    pipe_read = p[0];
    pipe_write = p2[1];
    m_pid = pid;
}

void MultiprocessWithTimeout::start_loop(const std::string & exe_arg) {
    // // old version
    // auto bytes = write(pipe_write, exe_arg.data(), exe_arg.size() + 1);
    sqlsim_write_buffer_to_fd(pipe_write, exe_arg);
}

void MultiprocessWithTimeout::wait(std::string & exe_ret, bool & success, std::string & reason) {
    wait_with_timeout(2147483647, exe_ret, success, reason);
}

void MultiprocessWithTimeout::wait_with_timeout(int timeout_ms, std::string & exe_ret, bool & success, std::string & reason) {

    exe_ret = "";
    success = false;
    reason = "";

    struct itimerval it;

    memset(&it, 0, sizeof(struct itimerval));

    it.it_value.tv_sec = timeout_ms / 1000;
    it.it_value.tv_usec = timeout_ms % 1000 * 1000;

    child_pid = m_pid;
    child_timeout = 0;
    auto old = signal(SIGALRM, alarm_handler);

    setitimer(ITIMER_REAL, &it, NULL);

    // int bytes;
    // char buf[1024];

    success = false;
    exe_ret.clear();
    success = sqlsim_read_buffer_from_fd(pipe_read, exe_ret);

    if (child_timeout) {
        reason = "timeout";
    }

    // // old version
    // while ((bytes = read(pipe_read, buf, sizeof(buf))) > 0) {
    //     exe_ret.append(buf, bytes);
    //     if (exe_ret.back() == '\0') {
    //         success = true;
    //         exe_ret.pop_back();
    //         break;
    //     }
    // }

    it.it_value.tv_sec = 0;
    it.it_value.tv_usec = 0;

    // reset clock
    setitimer(ITIMER_REAL, &it, NULL);

    child_pid = 0;
    child_timeout = 0;
    signal(SIGALRM, old);
}

void MultiprocessWithTimeout::kill() {
    if (m_pid > 0) {
    ::kill(m_pid, SIGKILL);
    }
}

MultiprocessWithTimeout::~MultiprocessWithTimeout() {
    if (m_pid > 0) {
        kill();
        close(pipe_read);
        close(pipe_write);

        int state;
        // wait child process end or timeout
        while(waitpid(m_pid, &state, 0) != -1);
    }
}