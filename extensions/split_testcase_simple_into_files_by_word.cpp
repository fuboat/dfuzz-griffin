#include <iostream>
#include <string>

#include "../include/utils.hh"

using namespace std;

int main(int argc, char** argv) {
    if (argc != 4) {
        cerr << "need $1 for input file, $2 for output dir, $3 for split word.";
        return 1;
    }

    string inputfile(argv[1]);
    string outputdir(argv[2]);
    string splitword(argv[3]);

    system(("mkdir -p \"" + outputdir + "\"").c_str());

    string testcase = getfilecontent(inputfile);
    testcase = remove_char_all(testcase, '\0');
    vector<string> testcase_split;
    split_statements_simple(testcase, testcase_split, splitword);

    int index = 0;

    for (const auto& testcase_split_unit : testcase_split) {
        ++index;

        string outputfile = outputdir + "/" + to_string(index);
        ofstream of(outputfile);

        of << testcase_split_unit;
    }

    return 0;
}