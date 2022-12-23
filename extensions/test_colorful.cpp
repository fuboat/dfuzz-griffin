#include "../include/colorful_testcase.hh"

#include <iostream>

using namespace std;

int main() {

    Metadata add, use, del;
    string start_str = "@ ";
    string stmt = "CREATE TABLE a (y INT)";

    add.addMetadataRow(string_to_name(""), string_to_type("TABLE"),
                       string_to_name("a"));

    std::cout << color_statement(stmt, use, add, del, start_str) << std::endl;

    return 0;
}