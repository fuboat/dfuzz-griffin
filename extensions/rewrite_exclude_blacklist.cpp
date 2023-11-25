#include <boost/xpressive/xpressive.hpp>
#include <iostream>
#include <sstream>

#include "../include/utils_string.hh"
#include "../include/utils.hh"

int main(int argc, char ** argv) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " <regex>, and input the test case via stdin." << std::endl;
    }

    boost::xpressive::sregex rex = boost::xpressive::sregex::compile(argv[1]);

    std::ostringstream sstr;
    sstr << std::cin.rdbuf();
    auto stmt = sstr.str();

    std::vector<std::string> stmts;

    split_statements_smart(stmt, stmts);

    std::string stmt_rewritten;

    for (auto& stmt : stmts) {
        if (boost::xpressive::regex_search(stmt, rex)) {
            // ignore it.
        } else {
            stmt_rewritten += stmt;
            stmt_rewritten.push_back('\0');
        }
    }

    std::cout << stmt_rewritten;

    return 0;
}