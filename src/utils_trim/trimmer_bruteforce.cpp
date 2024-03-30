#include "utils_trim/trimmer_bruteforce.hh"

#include <boost/algorithm/string.hpp>

namespace UtilsTrim {
TrimmerBurteForce::TrimmerBurteForce(std::string const& case_to_trim) {
    init(case_to_trim);
}

void TrimmerBurteForce::init(std::string const & case_to_trim) {
    original_case = case_to_trim;
    boost::split(token_splitted, original_case, boost::is_any_of(" "));
    auto new_end = std::remove_if(token_splitted.begin(), token_splitted.end(),
                                        [](const std::string& s) { return s.empty(); });
    token_splitted.erase(new_end, token_splitted.end());
    cur_length = (int) token_splitted.size();
    cur_pos = 0;
}

bool TrimmerBurteForce::is_trim_done() {
    return cur_pos < 0 || cur_length <= 0;
}

std::string TrimmerBurteForce::get_cur_trim_case() {
    std::string result;

    if (is_trim_done()) {
        return boost::algorithm::join(token_splitted, " ");
    }

    for (int i = 0; i < (int) token_splitted.size(); ++ i) {

        if (is_in_delete_area(i)) {
            continue;
        }

        result += token_splitted[i];
        result += " ";
    }

    return result;
}

void TrimmerBurteForce::trim_succeed() {

    int n = (int) token_splitted.size();

    token_splitted.erase(token_splitted.begin() + std::max(cur_pos, 0),
                         token_splitted.begin() + std::min(cur_pos + cur_length, n));
    token_splitted.erase(token_splitted.begin(),
                         token_splitted.begin() +
                         std::max(std::min(cur_pos + cur_length - n, (int) token_splitted.size()), 0));

    next_state();
}

void TrimmerBurteForce::trim_fail() {
    next_state();
}

void TrimmerBurteForce::next_state() {
    if (cur_pos > 0) {
        -- cur_pos;
    } else {
        -- cur_length;
        cur_pos = (int) token_splitted.size() - 1;
    }
}

bool TrimmerBurteForce::is_in_delete_area(int idx) {
    return (cur_pos <= idx && idx < cur_pos + cur_length) || (idx < cur_pos + cur_length - (int) token_splitted.size());
    // return (cur_pos <= idx && idx < cur_pos + cur_length);
}

}
