#ifndef FILE_UTILS_HH
#define FILE_UTILS_HH

#include <vector>
#include <set>
#include <string>

struct FileUtils {
    static bool get_testsuite(std::string const& dir_path,
                              std::vector<std::string>& testsuite);

    static bool get_testsuite(std::string const& dir_path,
                              std::vector<std::string>& testsuite,
                              std::vector<std::string>& filenames);
};

#endif