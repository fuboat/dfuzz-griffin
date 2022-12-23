#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"
#include <vector>
#include <string>

using namespace std;

void drop_stmt_generator(Metadata const& cur, vector<string>& stmt_generated) {
    for (const auto & row : cur.rows) {
        string type_str = type_to_string(row.type);
        string name_str = name_to_string(row.name);

        stmt_generated.push_back("DROP " + type_str + " " + name_str + ";");
    }
}