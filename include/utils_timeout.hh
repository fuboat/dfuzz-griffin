#ifndef UTILS_TIMEOUT_HH
#define UTILS_TIMEOUT_HH

#include <future>
#include <string>

void run_function_in_fork_with_timeout_v2(const std::function<std::string(void)>& func,
                                          int ms, std::string& exe_ret,
                                          bool& success, std::string & reason);

struct MultiprocessWithTimeout {
    std::function<std::string(void)> m_init_func;
    std::function<std::string(std::string)> m_loop_func;

    enum ProcessStatus {
        NOT_INIT,
        INITING,
        NOT_LOOP_ALREAY_INIT,
        LOOPING,
    };

    ProcessStatus m_status;
    pid_t m_pid;

    int pipe_read;
    int pipe_write;

    MultiprocessWithTimeout(
        std::function<std::string(void)> const& init_func,
        std::function<std::string(std::string)> const& loop_func);

    void start_init();
    void wait(std::string & exe_ret, bool & success, std::string & reason);
    void wait_with_timeout(int timeout_ms, std::string & exe_ret, bool & success, std::string & reason);
    void start_loop(const std::string & exe_arg);
    void kill();

    ~MultiprocessWithTimeout();
};

#endif