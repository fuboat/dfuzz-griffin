#include <iostream>
#include <fstream>

#include "../include/utils.hh"
#include "../include/file_utils.hh"

std::string getBasename(const std::string& filepath) {
    size_t pos = filepath.find_last_of("/\\");
    if(pos != std::string::npos) {
        return filepath.substr(pos + 1);
    }
    return filepath;
}

int main(int argc, char ** argv) {

    if (argc != 3) {
        std::cerr << "Please set $1 as the test case path, and $2 as the output of oneone statement." << std::endl;
        exit(1);
    }

    auto filename = std::string(argv[1]);
    auto outdir = std::string(argv[2]);

    auto basename = getBasename(filename);
    auto testcase = getfilecontent(filename);

    std::vector<std::string> stmts;
    split_statements_smart(testcase, stmts);

    for (int i = 0; i < (int) stmts.size(); ++ i) {

        auto outfilename = outdir + "/" + basename + ".oneone." + std::to_string(i);

        std::ofstream outf(outfilename);

        std::cerr << "out: " << outfilename << std::endl;

        if (!outf) {
            std::cerr << "outf for file " + outfilename + " failed." << std::endl;
            exit(1);
        }

        outf << stmts[i];
    }

    return 0;
}