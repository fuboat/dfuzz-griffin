#include "tokens.hh"

#include <string> 
#include <algorithm>

using namespace std;

static std::vector<std::string> split_string_by_char(
    std::string const& str_to_split,
    std::string const &chars_for_split)
{
    std::vector<std::string> split_result;

    split_result.push_back("");

    for (char c : str_to_split)  {
        if (chars_for_split.find(c) != string::npos) {
            split_result.push_back("");
        } else {
            split_result.back().push_back(c);
        }
    }

    return split_result;
}

static std::vector<std::string> remove_empty_string(
    vector<string> const& string_vec) {
    vector<string> result;

    for (const auto& str : string_vec) {
        if (!str.empty()) {
            result.push_back(str);
        }
    }

    return result;
}

static std::vector<std::string> remove_end_braket(
    vector<string> const& token_vec) {
    vector<string> result;

    for (const auto& token : token_vec) {
        if (token.size() >= 2 && token[token.size() - 1] == ')' &&
            token[token.size() - 2] == '(') {
            result.push_back(token.substr(0, token.size() - 2));
        } else {
            result.push_back(token);
        }
    }

    return result;
}

static std::vector<std::string> unique_vec(
    std::vector<string> const& token_vec) {
        vector<string> result = token_vec;

    std::sort(result.begin(), result.end());
    result.resize(std::unique(result.begin(), result.end()) - result.begin());

    return result;
}

namespace GriffinTokens
{
    using namespace std;

    vector<string> get_operator_tokens() {
        static vector<string> operator_token_vec =
            remove_empty_string(split_string_by_char(operator_tokens, "\r\n"));

        return operator_token_vec;
    }

    vector<string> get_aggregate_tokens() {
        static vector<string> aggregate_token_vec =
            remove_empty_string(split_string_by_char(aggregate_tokens, "\r\n"));
        
        return aggregate_token_vec;
    }

    vector<string> get_function_tokens() {
        static vector<string> function_token_vec = remove_end_braket(
            remove_empty_string(split_string_by_char(function_tokens, "\r\n")));

        return function_token_vec;
    }

    vector<string> get_null_tokens() {
        static vector<string> null_token_vec =
            remove_empty_string(split_string_by_char(null_tokens, "\r\n"));

        return null_token_vec;
    }

    vector<string> get_true_tokens() {
        static vector<string> true_token_vec =
            remove_empty_string(split_string_by_char(true_tokens, "\r\n"));
        
        return true_token_vec;
    }

    vector<string> get_false_tokens() {
        static vector<string> false_token_vec =
            remove_empty_string(split_string_by_char(false_tokens, "\r\n"));
        
        return false_token_vec;
    }
}