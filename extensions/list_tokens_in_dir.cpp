#include "../include/utils.hh"
#include "../include/utils_string.hh"
#include "../include/file_utils.hh"

#include <iostream>

int main(int argc, char ** argv) {

    if (argc != 2) {
        std::cerr << "Please set $1 as the dir path." << std::endl;
    }

    std::vector<std::string> testcases;

    FileUtils::get_testsuite(argv[1], testcases);

    std::vector<std::string> all_tokens;

    for (const auto & testcase : testcases) {
        auto tokens = split_string_by_w(testcase);

        std::sort(tokens.begin(), tokens.end());
        tokens.resize(std::unique(tokens.begin(), tokens.end()) - tokens.begin());

        all_tokens.insert(all_tokens.begin(), tokens.begin(), tokens.end());
    }

    std::sort(all_tokens.begin(), all_tokens.end());
    all_tokens.resize(std::unique(all_tokens.begin(), all_tokens.end()) - all_tokens.begin());

    for (const auto & token : all_tokens) {
        std::cout << token << std::endl;
    }

    return 0;
}