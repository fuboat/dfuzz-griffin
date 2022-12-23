#include "../include/utils_coverage_of_errmsg.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/utils.hh"

using namespace std;

DBMSMsgInst::DBMSMsgInst(std::string const &testcase_content, int map_size) : m_testcase_content(testcase_content), m_testcase_content_low(all_to_lower(testcase_content)), m_map_size(map_size) {}

std::vector<string> DBMSMsgInst::msg_to_inst_names(string const &msg) {

    bool is_debug_on = getenv("SQLSIM_DEBUG") != NULL;

    vector<string> inst_names;
    auto msg_tokens = split_string_by_w(msg);

    string prev;

    for (auto msg_token : msg_tokens) {

        if (msg_token.find("'") != string::npos ||
            msg_token.find("\"") != string::npos ||
            msg_token.find("[") != string::npos) {
            break;
        }

        if (!msg_token.empty() && !isalpha(msg_token[0])) {
            continue;
        }

        auto msg_token_low = all_to_lower(msg_token);

        if (m_testcase_content_low.find(msg_token_low) == std::string::npos &&
            !msg_token.empty() && isalpha(msg_token[0])) {

            bool is_all_alpha = true;

            for (auto c : msg_token) {
                if (!isalpha(c)) {
                    is_all_alpha = false;
                    break;
                }
            }

            if (is_all_alpha) {
                inst_names.push_back(prev + " " + msg_token);
                prev = msg_token;
                if (is_debug_on) {
                    std::cerr << msg_token << ",";
                }
            }
            else {
                prev = "";
            }
        }
        else {
            prev = "";
        }
    }

    return inst_names;
}

static long long get_hash_value(const string & token) {
    long long hash_value = 0;

    for (auto c : token) {
        hash_value = (hash_value * 255 + (int)c) % 1000000007;
    }

    return hash_value;
}

vector<int> DBMSMsgInst::msg_to_inst_ids(string const &msg) {
    
    vector<int> inst_ids;
    
    auto inst_names = msg_to_inst_names(msg);

    for (const auto & inst_name : inst_names) {
        auto h = get_hash_value(inst_name);
        inst_ids.push_back(h % m_map_size);
    }

    return inst_ids;
}