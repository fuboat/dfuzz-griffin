#include <boost/property_tree/ptree.hpp>
#include <boost/property_tree/ini_parser.hpp>
#include <boost/program_options/parsers.hpp>
#include <boost/program_options/options_description.hpp>
#include <boost/program_options/value_semantic.hpp>
#include <boost/program_options/variables_map.hpp>
#include <boost/format.hpp>
#include <boost/algorithm/string.hpp>

#include <string>
#include <sstream>
#include <iostream>
#include "../include/ini_utils.hh"

using namespace std;
namespace po = boost::program_options;

const char* g_odbc_ini_path =
    getenv("ODBCINI") ? getenv("ODBCINI") : "/root/.odbc.ini";


IniParser::IniParser(string const& ini_content) {
    stringstream stream(ini_content);
    auto options = po::parse_config_file(stream, po::options_description(), true);
    
    for (auto const & p : options.options) {
        auto key = p.string_key;
        auto value = p.value;
        kv_map[key] = *value.data();
        // std::cerr << key << "," << *value.data() << endl;
    }
}

bool IniParser::get(std::string const & key, std::string & value) const {
    auto it = kv_map.find(key);

    if (it != kv_map.end()) {
        value = it->second;
        return true;
    } else {
        return false;
    }
}

void IniParser::set(std::string const & key, std::string const & value) {
    kv_map[key] = value;
}

std::map<std::string, std::string> const & IniParser::get_map() const {
    return kv_map;
}

std::map<std::string, std::string> const IniParser::get_sub_map_by_prefix(
    std::string const& pre) const {
        
    map<string, string> ret;
    for (auto const& p : kv_map) {
        if (p.first.rfind(pre, 0) == 0) {
            ret[p.first.substr(pre.length())] = p.second;
        }
    }

    return ret;
}
