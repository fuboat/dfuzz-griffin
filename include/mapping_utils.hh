#ifndef MAPPING_UTILS_HH
#define MAPPING_UTILS_HH

#include <unordered_map>
#include <map>
#include <vector>
#include <string>

#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"

struct MappingUtil {
    std::unordered_map<std::string, std::string> mapping;

    MappingUtil(std::map<std::string, std::string> const & _mapping);
    MappingUtil(std::unordered_map<std::string, std::string> const & _mapping);

    std::vector<std::string> mapping_tokens(std::vector<std::string> const & orig);
    std::string mapping_token(std::string const & orig);
    Metadata mapping_metadata(Metadata const & orig);
    std::string mapping_stmt(std::string const & orig);
    name_t mapping_name_t(name_t const & orig);
};

#endif