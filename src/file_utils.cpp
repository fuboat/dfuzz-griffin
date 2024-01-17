#include <iostream>
#include <string>
#include <dirent.h>
#include <set>
#include <vector>
#include <algorithm>
#include <cassert>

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

        vector<string> filenames_tmp;

        while ((dir = readdir(d)) != NULL) {
            filenames_tmp.push_back(dir->d_name);
        }

        std::sort(filenames_tmp.begin(), filenames_tmp.end());

        for (const auto & filename : filenames_tmp) {
            string testcase_cur = getfilecontent(dir_path + "/" + filename);

            if (testcase_cur.size() > 0) {
                filenames.push_back(filename);
                testsuite.push_back(testcase_cur);
            }
        }
    } else {
        // not file?
        
        auto testcase = getfilecontent(dir_path);

        if (testcase.size() > 0) {
            filenames.push_back("file_only");
            testsuite.push_back(testcase);
        }
    }

    closedir(d);

    assert(filenames.size() == testsuite.size());

    return true;
}