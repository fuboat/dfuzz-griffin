//
// Created by root on 3/7/24.
//

#include "utils_trim/trimmer_braket_replace.hh"

#include <boost/algorithm/string.hpp>
#include <iostream>
#include "debug_helper.hh"

namespace UtilsTrim {

    TrimmerBraketReplace::TrimmerBraketReplace(const std::string &case_to_trim, bool replace_func_name_mode) :
            replace_func_name_mode(replace_func_name_mode) {
        init(case_to_trim);
    }

    void TrimmerBraketReplace::init(std::string const & case_to_trim) {
        original_case = case_to_trim;
        boost::split(token_splitted, original_case, boost::is_any_of(" "));
        cur_pos = (int) token_splitted.size();

        next_state();
    }

    bool TrimmerBraketReplace::is_trim_done() {
        return cur_pos < 0;
    }

    std::string TrimmerBraketReplace::get_cur_trim_case() {
        auto left = cur_pos;
        auto right = find_paired_right_bracket(cur_pos);

        auto top_left = get_previous_unpaired_bracket(left);
        auto top_right = get_next_unpaired_bracket(right);

        if (replace_func_name_mode) {
            left = std::max(left - 1, 0);
            top_left = std::max(top_left - 1, 0);
        }

        if (left < 0 || right < 0 || top_left < 0 || top_right < 0) {
            return boost::join(token_splitted, " ");
        }

        std::string result;

        for (int i = 0; i < (int) token_splitted.size(); ++i) {
            if (i < top_left || (left <= i && i <= right) || i > top_right) {
                result += token_splitted[i] + " ";
            }
        }

//        std::cerr << result << std::endl;

        return result;
    }

    int TrimmerBraketReplace::find_paired_left_bracket(int idx) {
        if (idx < 0 || idx >= (int) token_splitted.size()) {
            return -1;
        }

        if (token_splitted[idx] != ")") {
            return -1;
        }

        int right_bracket = 1;

        for (int i = idx - 1; i >= 0; -- i) {
            if (token_splitted[i] == "(") {
                -- right_bracket;
            } else if (token_splitted[i] == ")") {
                ++ right_bracket;
            }

            if (right_bracket == 0) {
                return i;
            }
        }

        return -1;
    }

    int TrimmerBraketReplace::find_paired_right_bracket(int idx) {
        if (idx < 0 || idx >= (int) token_splitted.size()) {
            return -1;
        }

        if (token_splitted[idx] != "(") {
            return -1;
        }

        int left_bracket = 1;

        for (int i = idx + 1; i < (int) token_splitted.size(); ++ i) {
            if (token_splitted[i] == "(") {
                ++ left_bracket;
            } else if (token_splitted[i] == ")") {
                -- left_bracket;
            }

            if (left_bracket == 0) {
                return i;
            }
        }

        return -1;
    }

    int TrimmerBraketReplace::get_previous_unpaired_bracket(int idx) {
        if (idx < 0 || idx >= (int) token_splitted.size()) {
            return -1;
        }

        int right_bracket = 0;

        for (int i = idx - 1; i >= 0; -- i) {
            if (token_splitted[i] == "(") {
                -- right_bracket;
            } else if (token_splitted[i] == ")") {
                ++ right_bracket;
            }

            if (right_bracket == -1) {
                return i;
            }
        }

        return -1;
    }

    int TrimmerBraketReplace::get_next_unpaired_bracket(int idx) {
        if (idx < 0 || idx >= (int) token_splitted.size()) {
            return -1;
        }

        int left_bracket = 0;

        for (int i = idx + 1; i < (int) token_splitted.size(); ++ i) {
            if (token_splitted[i] == "(") {
                ++ left_bracket;
            } else if (token_splitted[i] == ")") {
                -- left_bracket;
            }

            if (left_bracket == -1) {
                return i;
            }
        }

        return -1;
    }

    void TrimmerBraketReplace::trim_succeed() {
        auto left = cur_pos;
        auto right = find_paired_right_bracket(cur_pos);

        auto top_left = get_previous_unpaired_bracket(left);
        auto top_right = get_next_unpaired_bracket(right);

        if (left == -1 || right == -1 || top_left == -1 || top_right == -1) {
            cur_pos = left;
            next_state();
        } else {

            token_splitted.erase(token_splitted.begin() + right + 1, token_splitted.begin() + top_right + 1);
            token_splitted.erase(token_splitted.begin() + top_left, token_splitted.begin() + left);

            cur_pos = top_left + 1;

            next_state();
        }
    }

    void TrimmerBraketReplace::trim_fail() {
        next_state();
    }

    void TrimmerBraketReplace::next_state() {

        for (int i = cur_pos - 1; i >= 0; -- i) {
            if (token_splitted[i] == "(") {
                cur_pos = i;
                return;
            }
        }

        cur_pos = -1;
    }
}