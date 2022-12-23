#include "../include/utils_timeout.hh"

#include <string>
#include <iostream>
#include <cstdlib>
#include <unistd.h>
#include <sstream>

#include "../include/metadata.hh"

#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/version.hpp>
#include <boost/serialization/vector.hpp>

using namespace std;

int main() {

    string result, reason;
    bool success;

    Metadata m;

    run_function_in_fork_with_timeout_v2(
        [&m]() -> string {
            stringstream ofs;
            m.addMetadataRow(string_to_name("parent"), string_to_type("TABLE"),
                             string_to_name("child"));

            do {
                boost::archive::text_oarchive oa(ofs);
                oa << m;
            } while (0);

            return ofs.str();
        },
        1000, result, success, reason);
    
    stringstream ifs(result);

    if (success) {
        do {
            boost::archive::text_iarchive ia(ifs);
            ia >> m;
        } while (0);
    }

    cout << "metadata = " << m << ", success = " << success << ", reason = " << reason << endl;

    return 0;
}