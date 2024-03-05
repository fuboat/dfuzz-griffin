#include "utils_trim/trimmer_bruteforce.hh"

#include <boost/algorithm/string.hpp>

namespace UtilsTrim {
TrimmerBurteForce::TrimmerBurteForce(std::string const& case_to_trim) {
    init(case_to_trim);
}

void TrimmerBurteForce::init(std::string const & case_to_trim) {
    original_case = case_to_trim;
    boost::split(token_splitted, original_case, boost::is_any_of(" "));
    cur_length = (int) token_splitted.size();
    cur_pos = 0;
}

bool TrimmerBurteForce::is_trim_done() {
    return cur_pos < 0 || cur_length <= 0;
}

std::string TrimmerBurteForce::get_cur_trim_case() {
    std::string result;

    for (int i = 0; i < (int) token_splitted.size(); ++ i) {
        
        if (cur_pos <= i && i < cur_pos + cur_length) {
            continue;
        }
        
        result += token_splitted[i];
        result += " ";
    }

    return result;
}

void TrimmerBurteForce::trim_succeed() {
    token_splitted.erase(token_splitted.begin() + cur_pos,
                         token_splitted.begin() + cur_pos + cur_length);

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
        cur_pos = (int) token_splitted.size() - cur_length;
    }
}
}