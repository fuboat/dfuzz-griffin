#include "../include/ini_utils.hh"
#include "../include/file_utils.hh"
#include "../include/utils.hh"
#include "../include/debug_helper.hh"

#include <cassert>
#include <string>
#include <iostream>

using namespace std;

int main(int argc, char ** argv) {

    if (argc != 2) {
        cerr << "set $1 as prefix" << endl;
        exit(1);
    }

    string pre(argv[1]);
    string value;
    IniParser ini(getfilecontent("/root/.odbc.ini"));
    cout << get_debug_for_container(ini.get_sub_map_by_prefix(pre)) << endl;

    return 0;
}