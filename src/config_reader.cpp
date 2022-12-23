#include <boost/property_tree/ptree.hpp>
#include <boost/property_tree/json_parser.hpp>
#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <cstring>

using std::string;

void read_config(string const & json_str) {
    
    using namespace boost::property_tree;

    ptree pt;
    std::stringstream sstr(json_str);
    read_json(sstr, pt);

}