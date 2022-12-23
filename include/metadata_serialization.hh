#include "../include/metadata.hh"
#include "../include/utils.hh"
#include "../include/sqlsim_utils.hh"

#include <boost/serialization/vector.hpp>
#include <boost/serialization/map.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>

struct MetadataSerialization {
    Metadata m;

    template<class Archive>
    void save(Archive & ar, const unsigned int version) const
    {
        ar& (int) m.rows.size();

        for (const auto & row : m.rows) {
            ar& name_to_string(row.name) & type_to_string(row.type) &
                name_to_string(row.parent_name);
        }
    }
 
    template<class Archive>
    void load(Archive & ar, const unsigned int version) 
    {
        int size = 0;
        ar & size;

        for (int i = 0; i < size; ++ i) {
            string name, type, parent_name;
            ar & name & type & parent_name;

            m.addMetadataRow(string_to_name(parent_name), string_to_type(type),
                             string_to_name(name));
        }
    }
 
    BOOST_SERIALIZATION_SPLIT_MEMBER()
};
