#include "../include/utils_string.hh"
#include "../include/file_utils.hh"
#include "../include/utils.hh"

#include <iostream>

int main(int argc, char ** argv) {

    if (argc != 2) {
        std::cerr << "Please set $1 as the dir name of test cases for extract." << std::endl;
    }

    std::string dirname = argv[1];

    std::vector<std::string> testsuite;

    FileUtils::get_testsuite(dirname, testsuite);

    for (const auto& testcase : testsuite) {

        std::vector<std::string> stmts;
        split_statements_smart(testcase, stmts);

        for (const auto& stmt : stmts) {
            // std::cerr << "stmt = " << stmt << std::endl;
            auto extract_result = UtilsString::extract_string_literal(stmt);

        }
    }

    return 0;
}