#include "../include/utils.hh"

#include <string>
#include <fstream>
#include <iostream>
#include <cstring>
#include <sys/stat.h>   
#include <sys/types.h>
#include <boost/regex.hpp>

using namespace std;

std::string removeSQLComments(const std::string& sql) {
    boost::regex commentPattern("(--[^\\n]*|#[^\\n]*|/\\*.*?\\*/)",
                                boost::regex::perl | boost::regex::no_mod_s);
    std::string withoutComments = boost::regex_replace(sql, commentPattern, "");
    return withoutComments;
}

int main(int argc, char ** argv) {
    if (argc != 3) {
        printf("Usage: %s <input_case_path> <output_case_path>\n", argv[0]);
        exit(1);
    }

    string input_case_path(argv[1]);
    string output_case_path(argv[2]);

    string testcase_content = getfilecontent(input_case_path);
    string testcase_without_comment = removeSQLComments(testcase_content);

    ofstream outf(output_case_path);
    outf << testcase_without_comment;
    outf.close();

    return 0;
}