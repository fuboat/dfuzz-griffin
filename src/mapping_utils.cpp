#include "../include/mapping_utils.hh"
#include "../include/utils.hh"
#include "../include/sqlsim_utils.hh"

using namespace std;

MappingUtil::MappingUtil(map<string, string> const& _mapping)
    : mapping(_mapping.begin(), _mapping.end()) {
    for (const auto& p : _mapping) {
        mapping[all_to_lower(p.first)] = p.second;
    }
}

MappingUtil::MappingUtil(unordered_map<string, string> const& _mapping)
    : mapping(_mapping.begin(), _mapping.end()) {
    for (const auto& p : _mapping) {
        mapping[all_to_lower(p.first)] = p.second;
    }
}

vector<string> MappingUtil::mapping_tokens(vector<string> const & orig) {
    vector<string> result;

    for (const auto & token : orig) {
        result.push_back(mapping_token(token));
    }

    return result;
}

string MappingUtil::mapping_token(string const & orig) {
    
    auto it = mapping.find(all_to_lower(orig));

    if (it == mapping.end()) {
        return orig;
    } else {
        return it->second;
    }
}

string MappingUtil::mapping_stmt(string const & orig) {

    auto tokens = split_string_by_w(orig);
    auto tokens_mapped = mapping_tokens(tokens);

    return concat_string(tokens_mapped);
}

name_t MappingUtil::mapping_name_t(name_t const & orig) {
    return string_to_name(mapping_token(name_to_string(orig)));
}

Metadata MappingUtil::mapping_metadata(Metadata const & orig) {

    Metadata result;

    for (auto const& row : orig.rows) {
        result.addMetadataRow(mapping_name_t(row.parent_name), row.type,
                              mapping_name_t(row.name));
    }

    return result;
}