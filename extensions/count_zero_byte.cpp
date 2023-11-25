#include "../include/utils.hh"

#include <iostream>

int main(int argc, char ** argv) {

    if (argc != 2) {
        std::cerr << "Please set $1 as the file to count zero byte." << std::endl;
        exit(1);
    }

    auto testcase = getfilecontent(argv[1]);

    int zerobyte_count = 0;

    for (char c : testcase) {
        if (c == '\0') {
            ++ zerobyte_count;
        }
    }

    std::cout << zerobyte_count;

    return 0;
}