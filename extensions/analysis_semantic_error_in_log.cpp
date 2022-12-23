#include "../include/utils.hh"

#include <string>
#include <iostream>
#include <map>

using namespace std;

int main(int argc, char ** argv) {

    cerr << "Please set $1 as the log file\n"
            "$2 as the skip count from the head\n"
            "$3 as the log spliter (default '<<<<<')\n"
            "$4 as the semantic error classifier (default ':')"
         << endl;

    string filename(argv[1]);
    string spliter = "<<<<<", classifier = ":";
    int skip_count = 0;

    if (argc >= 3) {
        skip_count = atoi(argv[2]);
    }

    if (argc >= 4) {
        spliter = argv[3];
    }

    if (argc >= 5) {
        classifier = argv[4];
    }

    string file_content = getfilecontent(filename);
    map<string, int> classify;

    int total = 0;

    size_t pos = 0;
    while ((pos = file_content.find(spliter, pos + spliter.length())) != string::npos) {

        cerr << "pos = " << pos << endl;

        if (skip_count > 0) {
            -- skip_count;
            continue;
        }

        size_t next_pos = file_content.find(spliter, pos + spliter.length());
        size_t next_c = file_content.find(classifier.data(), pos + spliter.length());

        if (next_c == string::npos || next_c > next_pos) {
            if (next_pos - (pos + spliter.length()) <= 1) {
                ++classify["semantic-correct"];
            }
        } else {
            ++ classify[file_content.substr(pos + spliter.length(), next_c - (pos + spliter.length()))];
        }

        ++ total;
    }

    for (auto p : classify) {
        std::cout << p.first << ": " << p.second << endl;
    }

    cout << "total: " << total;

    return 0;
}