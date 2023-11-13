#include "../include/utils_string.hh"

#include <vector>
#include <boost/algorithm/string.hpp>
#include <boost/xpressive/xpressive.hpp>
#include <string>
#include <regex>

namespace UtilsString {

using namespace std;

bool contain_low_alpha(string const & token) {
    for (auto c : token) {
        if ('a' <= c && c <= 'z') {
            return true;
        }
    }

    return false;
}

bool contain_upper_alpha(string const & token) {

    for (auto c : token) {
        if ('A' <= c && c <= 'Z') {
            return true;
        }
    }

    return false;
}

bool contain_alpha(string const & token) {

    for (auto c : token) {
        if (isalpha(c)) {
            return true;
        }
    }

    return false;
}

bool is_low_token(string const & token) {
    
    return contain_low_alpha(token) && !contain_upper_alpha(token);
}

std::string replace_char(std::string const& target_string,
                         std::string const& chars_to_replace, char c) {
    std::string result = target_string;

    for (auto& cc : result) {
        if (chars_to_replace.find(cc) != string::npos) {
            // cc is one of the chars to replace
            cc = c;
        }
    }

    return result;
}

std::string string_to_one_line(std::string const & orig) {
    string result = replace_char(orig, "\r\n", ' ');
    return result;
}

long long hash_str(std::string const & str) {
    
    long long hash_v = 0;
    
    for (auto c : str) {
        hash_v = ((hash_v * 255) + (c + 1)) % 1000000007;
    }

    return hash_v;
}

std::vector<std::string> split_string(const std::string& input,
                                      const std::string& delimiter) {
    std::vector<std::string> tokens;
    boost::algorithm::split(tokens, input, boost::is_any_of(delimiter));
    return tokens;
}

std::vector<std::string> extract_string_literal(const std::string & s) {
    std::vector<std::string> results;
    size_t pos = 0;

    while (pos < s.size()) {
        size_t start = s.find('\'', pos);
        if (start == std::string::npos) break;
        
        size_t end = s.find('\'', start + 1);
        if (end == std::string::npos) break;

        results.push_back(s.substr(start, end - start + 1));
        pos = end + 1;
    }

    return results;
}

bool passBlackListAndWhiteList(std::string& stmt,
                               boost::xpressive::sregex* blacklist,
                               boost::xpressive::sregex* whitelist) {
    if (blacklist != NULL && boost::xpressive::regex_search(stmt, *blacklist)) {
        stmt = boost::xpressive::regex_replace(stmt, *blacklist, " ");
    }

    if (whitelist != NULL &&
        !boost::xpressive::regex_search(stmt, *whitelist)) {
        return false;
    }

    return true;
}
}  // namespace UtilsString
