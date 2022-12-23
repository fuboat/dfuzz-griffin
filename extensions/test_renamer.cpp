#include "../include/testcase_renamer.hh"
#include "../include/sqlsim_utils.hh"

#include <string>
#include <iostream>

using namespace std;

int main() {
    set<string> used_low_tokens = { "a", "x" };
    Metadata cur;

    cur.addMetadataRow(string_to_name(""), string_to_type("TABLE"),
                       string_to_name("a"));
    cur.addMetadataRow(string_to_name("a"), string_to_type("INT"),
                       string_to_name("x"));

    vector<string> testcase = {"CREATE TABLE a (X INT);",
                               "INSERT INTO A(x) VALUES (100);",
                               "SELECT * FROM A;", "DROP TABLE a;"};
    vector<string> testcase_result;
    
    testcase_renamer(used_low_tokens, testcase, testcase_result);

    cout << "[TESTCASE metadata MODE]:" << endl;

    for (auto const & stmt : testcase_result) {
        cout << "  " << stmt << endl;
    }

    testcase_renamer(cur, testcase, testcase_result);

    cout << endl;
    cout << "[TESTCASE set<string> MODE]:" << endl;

    for (auto const & stmt : testcase_result) {
        cout << "  " << stmt << endl;
    }

    return 0;
}