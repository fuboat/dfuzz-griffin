#ifndef SERIALIZATION_UTILS_HH
#define SERIALIZATION_UTILS_HH

#include "../include/metadata.hh"

struct SerializationUtil {
    // from_metadata();
    // to_metadata();

    bool from_metadata(Metadata const & from);
    bool to_metadata(Metadata & to);

    bool from_metadata_vector(vector<Metadata> const & from);
    bool to_metadata_vector(vector<Metadata> & to);

    bool from_string_vector(vector<string> const & from);
    bool to_string_vector(vector<string> const & to);

    string get_serialization();
};

#endif