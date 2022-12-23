#include "../include/metadata.hh"
#include "../include/utils.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/utils_string.hh"

#include <vector>
#include <string>
#include <map>
#include <set>

using namespace std;

std::string random_token(const int len) {
    static const char alphanum[] =
        "abcdefghijklmnopqrstuvwxyz";
    std::string tmp_s;
    tmp_s.reserve(len);

    for (int i = 0; i < len; ++i) {
        tmp_s += alphanum[rand() % (sizeof(alphanum) - 1)];
    }
    
    return tmp_s;
}

void stmt_renamer(Metadata const& pre, string const& stmt, string& result,
                  map<string, string>& mapping) {
    auto stmt_tokens = split_string_by_w(stmt);

    for (auto& stmt_token : stmt_tokens) {
        auto low_token = all_to_lower(stmt_token);

        if (mapping.count(low_token)) {
            stmt_token = mapping[low_token];
        } else {
            auto lft = pre.rows_1name_2type_3parent_name.lower_bound(
                Metadata::MetadataRow(Metadata::name_token_min,
                                      Metadata::type_token_min,
                                      string_to_name(stmt_token)));
            auto rht = pre.rows_1name_2type_3parent_name.lower_bound(
                Metadata::MetadataRow(Metadata::name_token_max,
                                      Metadata::type_token_max,
                                      string_to_name(stmt_token)));

            if (lft != rht) {
                // existed in pre.
                // need to replace.
                stmt_token = mapping[low_token] = random_token(6);

            } else {
                // not exist:
                // no need to replace.
                stmt_token = mapping[low_token] = stmt_token;
            }
        }
    }

    result = concat_string(stmt_tokens);
}

void testcase_renamer(Metadata const& pre, vector<string> const& testcases,
                      vector<string>& results) {
    map<string, string> mapping;

    results.clear();

    for (auto const & stmt : testcases) {

        string result;
        stmt_renamer(pre, stmt, result, mapping);
        results.push_back(result);
    }
}

void stmt_renamer(set<string> const& used_low_tokens, string const& stmt,
                  string& result, map<string, string>& mapping) {
    auto stmt_tokens = split_string_by_w(stmt);

    for (auto& stmt_token : stmt_tokens) {
        auto low_token = all_to_lower(stmt_token);

        if (mapping.count(low_token)) {
            stmt_token = mapping[low_token];
        } else {

            bool is_used = (used_low_tokens.count(low_token) > 0);

            if (is_used) {
                // existed in pre.
                // need to replace.
                stmt_token = mapping[low_token] = random_token(6);

            } else {
                // not exist:
                // no need to replace.
                stmt_token = mapping[low_token] = stmt_token;
            }
        }
    }

    result = concat_string(stmt_tokens);
}

void testcase_renamer(set<string> const& used_low_tokens,
                      vector<string> const& testcases,
                      vector<string>& results) {
    map<string, string> mapping;

    results.clear();

    for (auto const & stmt : testcases) {

        string result;
        stmt_renamer(used_low_tokens, stmt, result, mapping);
        results.push_back(result);
    }    
}

void testcase_renamer(vector<string> const& testcases_lowtk_uppkw,
                      vector<string>& results) {
    set<string> used_low_tokens;

    for (auto const& stmt : testcases_lowtk_uppkw) {
        auto tokens = split_string_by_w(stmt);
        for (auto const & token : tokens) {
            if (UtilsString::is_low_token(token)) {
                used_low_tokens.insert(token);
            }
        }
    }
    
    map<string, string> mapping;

    for (auto const & token : used_low_tokens) {
        mapping[token] = random_token(6);
    }

    for (auto const& stmt : testcases_lowtk_uppkw) {
        auto tokens = split_string_by_w(stmt);
        for (auto & token : tokens) {
            if (mapping.count(token)) {
                token = mapping[token];
            }
        }
        results.push_back(concat_string(tokens));
    }
}