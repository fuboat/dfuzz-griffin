#include "../include/utils.hh"

#include <string>
#include <fstream>
#include <iostream>
#include <cstring>
#include <sys/stat.h>   
#include <sys/types.h>
#include <boost/regex.hpp>

#define SQUIRREL_MUTATE_CORE_LIMIT 500
#define SQUIRREL_MUTATE_STMT_LIMIT 5
#define SQUIRREL_MIN_STMT_LENGTH 6              /*** If a stmt's length is smaller than this value, then consider it as an empty statement and ignore it. ***/

using namespace std;

std::string removeSQLComments(const std::string& sql) {
    boost::regex commentPattern("(--[^\\n]*|#[^\\n]*|/\\*.*?\\*/)",
                                boost::regex::perl | boost::regex::no_mod_s);
    std::string withoutComments = boost::regex_replace(sql, commentPattern, "");
    boost::regex emptyLinePattern("(\\n[\\s\\t]*\\n)+", boost::regex::perl);
    return boost::regex_replace(withoutComments, emptyLinePattern, std::string(1, '\0'));
}

int main(int argc, char ** argv) {

    if (argc != 4) {
        
        printf("Usage: %s <input_case_path> <output_dir> <output_file_prefix>\n", argv[0]);

        exit(1);
    }

    string input_case_path(argv[1]);
    string output_dir(argv[2]);
    string output_file_prefix(argv[3]);

    string testcase_content = getfilecontent(input_case_path);
    std::vector<std::string> stmts;
    split_statements_smart(testcase_content, stmts);

    string current_testcase;
    vector<string> testcase_splitted;

    int tot_stmts = 0;

    for (auto stmt : stmts) {

        stmt = removeSQLComments(stmt);

        if (stmt.size() > SQUIRREL_MUTATE_CORE_LIMIT) {
            // ignore `stmt` when it is too large.
            continue;
        }

        if (stmt.size() < SQUIRREL_MIN_STMT_LENGTH) {
            continue;
        }

        if (current_testcase.size() + stmt.size() >
                SQUIRREL_MUTATE_CORE_LIMIT ||
            tot_stmts >= SQUIRREL_MUTATE_STMT_LIMIT) {
            testcase_splitted.push_back(current_testcase);
            current_testcase = stmt;
            tot_stmts = 1;
        } else {
            ++ tot_stmts;
            current_testcase.push_back('\0');
            current_testcase += stmt;
        }
    }

    testcase_splitted.push_back(current_testcase);

    /* Save these test cases */

    

    int number_width = to_string(testcase_splitted.size()).size();

    for (int i = 0; i < (int) testcase_splitted.size(); ++ i) {
        char number[100];
        sprintf(number, "%0*d", number_width, (int)i);
        string outputpath =
            output_dir + "/" + output_file_prefix + "." + std::string(number);
        ofstream outf(outputpath);
        if (!outf) {
            std::string errmsg = strerror(errno);
            std::cerr << "Write to path " << outputpath << " failed: " << std::endl;
            break;
        }
        outf << testcase_splitted[i];
        outf.close();
    }

    return 0;
}