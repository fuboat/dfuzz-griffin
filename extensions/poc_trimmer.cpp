#include <iostream>
#include <string>

#include "../include/utils.hh"
#include <stdlib.h>
#include <unistd.h>
#include <sys/signal.h>
#include <sys/wait.h>
#include <cassert>

using namespace std;

bool target_crash(string const & input, string const & target_path) {
    
    int des_p[2], ch_in, ch_out, pid;

    if (pipe(des_p) == -1) {
        perror("pipe failed");
        exit(1);
    }

    if ((pid = fork()) == 0) {
        close(des_p[1]);

        int close_p[2];
        if (pipe(close_p) == -1) {
            perror("pipe failed");
            exit(1);
        }

        dup2(close_p[1], STDOUT_FILENO);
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

    if (argc != 3) {
        std::cerr << "set $1 as poc to trim, $2 as the target binary path";
        exit(1);
    }

    auto content = getfilecontent(argv[1]);

    vector<string> stmts;
    split_statements_simple(content, stmts);

    for (int i = 0; i < (int) stmts.size(); ++ i) {
        // try remove stmts[i].
        vector<string> stmts_removed_ith = stmts;
        stmts_removed_ith.erase(stmts_removed_ith.begin() + i);
        if (target_crash(concat_string(stmts_removed_ith), argv[2]) /*can remove stmts[i]*/) {
            stmts.erase(stmts.begin() + i);
            -- i;
        }
    }

    cout << concat_string(stmts) << endl;

    return 0;
}