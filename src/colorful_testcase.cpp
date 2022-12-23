#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/utils.hh"

#include <boost/algorithm/string/trim.hpp>

#include <string>
#include <vector>
#include <unordered_map>

using namespace std;

void mapping_stmt(const string& stmts,
                  const unordered_map<name_t, string>& mapping,
                  string& result) {
    auto stmts_split = split_string_by_w(stmts);

    for (auto& token_str : stmts_split) {
        auto it = mapping.find(string_to_name(token_str, false));
        if (it != mapping.end()) {
            token_str = it->second;
        }
    }

    // SQLSIM_DEBUG_VAR(stmts_split);

    result = concat_string(stmts_split);
}

string color_statement(string const& stmt_orig, Metadata const& add,
                       Metadata const& del, Metadata const& use,
                       string const& start_str) {
    string stmt = boost::trim_copy_if(stmt_orig, boost::is_any_of(" \n\t\r"));

    unordered_map<name_t, string> color_mapping;

    for (auto row : use.rows) {
        // red color.
        color_mapping[row.name] = "\033[1;4;31m" + name_to_string(row.name) + "\033[0m";
    }

    for (auto row : del.rows) {
        // blue color.
        color_mapping[row.name] = "\033[1;4;34m" + name_to_string(row.name) + "\033[0m";
    }

    for (auto row : add.rows) {
        // green color.
        color_mapping[row.name] = "\033[1;4;32m" + name_to_string(row.name) + "\033[0m";
    }

    string mapping_ret;

    mapping_stmt(stmt, color_mapping, mapping_ret);

    return start_str + mapping_ret;
}

string color_testcase(vector<string> const & testcase,
                    vector<Metadata> const & metadata_add,
                    vector<Metadata> const & metadata_del,
                    vector<Metadata> const & metadata_use,
                    vector<string> const & start_strs) {

    string ret;

    for (int i = 0; i < (int) testcase.size(); ++ i) {
        ret += color_statement(testcase[i], metadata_add[i], metadata_del[i],
                        metadata_use[i], start_strs[i]) + "\n";
    }

    return ret;
}