#include "../include/utils.hh"
#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"

#include <vector>
#include <set>

using namespace std;

void low_up_mark_testcase(vector<string>   const &testcase_orig,
                          vector<Metadata> const &metadata_add,
                          vector<Metadata> const &metadata_del,
                          vector<Metadata> const &metadata_use,
                          vector<string> &result) {
    
    result.clear();

    for (int i = 0; i < (int) testcase_orig.size(); ++ i) {

        auto tokens = split_string_by_w(testcase_orig[i]);
        auto token_map = map<string, string>();

        for (auto token : tokens) {
            token_map[all_to_lower(token)] = all_to_upper(token);
        }

        vector<string> names_to_check;

        for (auto row_add : metadata_add[i].rows) {
            names_to_check.push_back(name_to_string(row_add.name));
        }

        for (auto row_del : metadata_del[i].rows) {
            names_to_check.push_back(name_to_string(row_del.name));
        }

        for (auto row_use : metadata_use[i].rows) {
            names_to_check.push_back(name_to_string(row_use.name));
        }

        bool pass_check = true;

        for (auto const & name_to_check : names_to_check) {

            if (token_map.count(all_to_lower(name_to_check)) == 0) {
                pass_check = false;
                break;
            } else {
                token_map[all_to_lower(name_to_check)] = all_to_lower(name_to_check);
            }
        }

        if (names_to_check.size() == 0) {
            pass_check = false;
        }

        if (pass_check) {

            string stmt;

            for (auto const & token : tokens) {
                stmt += token_map[all_to_lower(token)];
            }

            result.push_back(stmt);
        }
    }
}