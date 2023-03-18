#ifndef __METADATA_ISOMORPHISM_HH__
#define __METADATA_ISOMORPHISM_HH__
#include <memory>
#include <sstream>
#include <map>

#include "../include/metadata.hh"
#include "../include/utils.hh"

namespace MetadataIsomorphism {
    typedef std::tuple<Metadata, Metadata, Metadata> metadata_add_del_use_t;
    std::string metadata_to_isomorphism_flag(Metadata const& metadata);
    bool mapping_metadata(metadata_add_del_use_t const& src,
                      metadata_add_del_use_t const& template_metadata,
                      metadata_add_del_use_t & dest);
    bool mapping_metadata(metadata_add_del_use_t const& src,
                      metadata_add_del_use_t const& template_metadata,
                      metadata_add_del_use_t & dest,
                      std::map<name_t, name_t> & mapping_rule);
    std::string metadata_to_isomorphism_flag(
        metadata_add_del_use_t const& metadata);
}
#endif
