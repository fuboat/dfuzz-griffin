#include "../include/utils.hh"
#include "../include/file_utils.hh"

#include <string>
#include <fstream>
#include <iostream>
#include <cstring>
#include <sys/stat.h>   
#include <sys/types.h>
#include <boost/regex.hpp>

using namespace std;

std::string removeSQLComments(const std::string& sql) {
    static boost::regex commentPattern(
        "(--[^\\n]*|#[^\\n]*|/\\*.*?\\*/)",
        boost::regex::perl | boost::regex::no_mod_s);
    std::string withoutComments = boost::regex_replace(sql, commentPattern, "");
    return withoutComments;
}

bool checkWhetherStartWithSelect(const std::string &sql) {
    static boost::regex pattern("^\\s*SELECT.*", boost::regex::icase);
    return boost::regex_match(sql, pattern);
}

std::string remainFirstStmtOnly(const std::string &sql) {
    if (sql.find(';') == std::string::npos) {
        return sql;
    } else {
        return sql.substr(0, sql.find(';') + 1);
    }
}

int main(int argc, char ** argv) {
    if (argc != 3) {
        printf("Usage: %s <input_dir_path> <output_dir_path>\n", argv[0]);
        exit(1);
    }

    // recursively mkdir output_dir_path
    string input_dir_path(argv[1]);
    string output_dir_path(argv[2]);
    system(("mkdir -p " + output_dir_path).data());

    std::vector<std::string> testsuite;
    std::vector<std::string> filenames;
    FileUtils::get_testsuite(input_dir_path, testsuite, filenames);

    std::set<std::string> stmts_filtered_set;

    for (int i = 0; i < (int) testsuite.size(); ++ i) {
        auto testcase_content = testsuite[i];
        string testcase_without_comment = removeSQLComments(testcase_content);
        string testcase_mining;
        int stmt_count = 0;
        int file_index = 0;

        std::vector<std::string> stmts;
        split_statements_smart(testcase_without_comment, stmts);

        for (const auto& stmt : stmts) {
            // Only keep stmts starting with SELECT
            if (checkWhetherStartWithSelect(stmt)) {
                auto stmt_filtered = remainFirstStmtOnly(stmt);

                if (stmts_filtered_set.find(stmt_filtered) == stmts_filtered_set.end()) {
                    // Only keep unique stmts
                    stmts_filtered_set.insert(stmt_filtered);
                    testcase_mining += stmt_filtered;
                    ++ stmt_count;
                    testcase_mining.push_back('\0');
                } else {
                    // ignore duplicate stmts
                }
            }

            // each time stmt_count >= 10, output to a individial file, and clear testcase_mining, continue the loop.
            if (stmt_count >= 10) {
                ofstream outf(output_dir_path + "/" + filenames[i] + "." + std::to_string(file_index ++));
                outf << testcase_mining;
                outf.close();
                testcase_mining.clear();
                stmt_count = 0;
            }
        }

        // output the remaining stmts
        if (stmt_count > 0) {
            ofstream outf(output_dir_path + "/" + filenames[i] + "." + std::to_string(file_index ++));
            outf << testcase_mining;
            outf.close();
            testcase_mining.clear();
            stmt_count = 0;
        }
    }

    return 0;
}