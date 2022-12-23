#include <iostream>
#include <string>
#include <dirent.h>
#include <set>
#include <vector>

#include "../include/file_utils.hh"
#include "../include/utils.hh"

using namespace std;

bool FileUtils::get_testsuite(string const& dir_path,
                              vector<string>& testsuite) {
    
    vector<string> filenames;
    return get_testsuite(dir_path, testsuite, filenames);
}

bool FileUtils::get_testsuite(string const& dir_path, vector<string>& testsuite,
                              vector<string>& filenames) {
    DIR* d;
    struct dirent* dir;

    d = opendir(dir_path.c_str());

    if (d) {
        while ((dir = readdir(d)) != NULL) {
            string testcase_cur = getfilecontent(dir_path + "/" + dir->d_name);

            testsuite.push_back(testcase_cur);
            filenames.push_back(dir->d_name);
        }
    }

    return true;
}