#include "../include/utils_timeout.hh"

#include <iostream>
#include <vector>
#include <unistd.h>
#include <cstdio>
#include <cassert>

using namespace std;

int main() {

    bool success;
    string exe_ret, reason;

    std::vector<MultiprocessWithTimeout> processes;

    for (int i = 0; i < 100; ++ i) {
        auto init_func = [i]() -> string {
            fprintf(stderr, "[process id = %d] Start executing init_func()\n", i);
            fprintf(stderr, "[process id = %d] Finish executing init_func\n", i);

            return "It is the result of init_func (process id = " + std::to_string(i) + ")";
        };

        auto loop_func = [i](string arg) -> string {

            fprintf(stderr, "[process id = %d] start executing loop_func(arg = %s)\n", i, arg.data());
            fprintf(stderr, "[process id = %d] Finish executing loop_func\n", i);

            assert(false);

            return "It is the result of loop_func (process id = " + std::to_string(i) + ")";
        };

        processes.push_back(MultiprocessWithTimeout(init_func, loop_func));
    }

    for (int i = 0; i < 100; ++ i) {
        processes[i].start_init();
    }

    for (int i = 0; i < 100; ++ i) {
        processes[i].wait_with_timeout(10000, exe_ret, success, reason);
        fprintf(stderr,
                "[main process] success = %d, reason = %s, exe_ret = %s\n",
                success, reason.data(), exe_ret.data());
    }

    for (int i = 0; i < 10; ++ i) {
        processes[i].start_loop(to_string(i));
    }

    for (int i = 0; i < 10; ++ i) {
        processes[i].wait_with_timeout(10000, exe_ret, success, reason);
        fprintf(stderr,
                "[main process] success = %d, reason = %s, exe_ret = %s\n",
                success, reason.data(), exe_ret.data());
    }

    for (int i = 0; i < 10; ++i) {
        processes[i].start_loop(to_string(i * 100));
    }

    for (int i = 0; i < 10; ++ i) {
        processes[i].wait_with_timeout(10000, exe_ret, success, reason);
        fprintf(stderr,
                "[main process] success = %d, reason = %s, exe_ret = %s\n",
                success, reason.data(), exe_ret.data());
    }

    return 0;
}