#include <fstream>
#include <iostream>

#include "../include/utils.hh"
#include <boost/regex.hpp>
#include <boost/algorithm/string_regex.hpp>

using namespace std;

int main() {

    std::vector<std::string> result;

    auto content = getfilecontent("/dev/shm/testcase_once");
    boost::algorithm::split_regex(result, content, boost::regex(">>>>>>>>>>"));

    assert(result.size() == 4u);

    std::ofstream("/dev/shm/testcase1_colored_sync") << result[0];
    std::ofstream("/dev/shm/testcase2_colored_sync") << result[1];
    std::ofstream("/dev/shm/testcase_after_reshuffle_colored_sync") << result[2];
    std::ofstream("/dev/shm/testcase_after_mutation_colored_sync") << result[3];

    return 0;
}