#include <iostream>
#include <string>

#include "../include/utils.hh"
#include "../include/utils_string.hh"
#include <boost/algorithm/string.hpp>
#include <stdlib.h>
#include <unistd.h>
#include <sys/signal.h>
#include <sys/wait.h>
#include <cassert>
#include <fcntl.h>

using namespace std;

bool target_crash(string const & input, string const & target_path) {
    
    int des_p[2], ch_in, ch_out, pid;

    if (pipe(des_p) == -1) {
        perror("pipe failed");
        exit(1);
    }

    if ((pid = fork()) == 0) {
        close(des_p[1]);

        // int close_p[2];
        // if (pipe(close_p) == -1) {
        //     perror("pipe failed");
        //     exit(1);
        // }

        // dup2(close_p[1], STDOUT_FILENO);
        int dev_null_fd = open("/dev/null", O_WRONLY); // open /dev/null for writing
        dup2(dev_null_fd, STDOUT_FILENO); // duplicate the file descriptor onto STDOUT_FILENO
        dup2(dev_null_fd, STDERR_FILENO);
        close(dev_null_fd);
        dup2(des_p[0], STDIN_FILENO);

        execlp(target_path.data(), target_path.data(), NULL);

        perror("execlp failed");

        exit(-1);
    } else {
        close(des_p[0]);
        write(des_p[1], input.data(), input.size());
        close(des_p[1]);

        int status;

        if (waitpid(pid, &status, WUNTRACED) >= 0) {

            if (WIFSIGNALED(status)) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }

    }

    assert(false);
}

int main(int argc, char ** argv) {

    signal(SIGPIPE, SIG_IGN);

    if (argc != 3) {
        std::cerr << "set $1 as poc to trim, $2 as the target binary path";
        exit(1);
    }

    std::cerr << "File trim target: " << argv[1] << std::endl;

    auto content = getfilecontent(argv[1]);

    if (!target_crash(content, argv[2])) {
        std::cerr << "[[Not a crash.]]" << std::endl;
        exit(1);
    }

    std::cerr << "[[Is a crash. start trim.]]" << std::endl;

    vector<string> stmts;
    split_statements_smart(content, stmts);

#if 0
    for (int i = 0; i < (int) stmts.size(); ++ i) {
        // try remove stmts[i].
        vector<string> stmts_removed_ith = stmts;
        stmts_removed_ith.erase(stmts_removed_ith.begin() + i);
        string testcase =
            boost::algorithm::join(stmts_removed_ith, std::string("\0", 1));
        if (target_crash(testcase, argv[2]) /*can remove stmts[i]*/) {
            stmts.erase(stmts.begin() + i);
            -- i;
        }
    }
#endif

    int steps = 1;

    while (steps < INT_MAX && (long long)steps * 2 < stmts.size()) {
        steps *= 2;
    }

    while (steps >= 1) {
        std::cerr << "trim steps = " << steps
                << ", current size = " << stmts.size() << endl;

        vector<bool> if_keep(stmts.size(), true);

        for (int i = 0; i < (int)stmts.size(); i += steps) {
            // try to remove stmts [i, i + steps)

            vector<string> stmts_to_test;

            for (int j = 0; j < (int)stmts.size(); ++j) {
                if (if_keep[j] && !(i <= j && j < i + steps)) {
                    stmts_to_test.push_back(stmts[j]);
                }
            }

            string content_to_test =
                boost::algorithm::join(stmts_to_test, std::string("\0", 1));

            if (target_crash(content_to_test, argv[2]) /*can remove stmts[i]*/) {
                for (int j = i; j < i + steps && j < (int)stmts.size(); ++j) {
                    if_keep[j] = false;
                }
            }
        }

        vector<string> stmts_after_trim_this_step;

        for (int j = 0; j < (int)stmts.size(); ++j) {
            if (if_keep[j]) {
                stmts_after_trim_this_step.push_back(stmts[j]);
            }
        }

        stmts = stmts_after_trim_this_step;
        steps /= 2;
    }

    string output = boost::algorithm::join(stmts, std::string("\0", 1));
    std::cout << output << std::endl;

    std::cerr << "[[Trim finished.]]" << std::endl;

    return 0;
}