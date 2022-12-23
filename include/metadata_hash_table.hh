#include "../include/metadata.hh"

#include <iostream>
#include <vector>
#include <map>

struct Metadata3HashTable {

    struct value_type {
        Metadata add, del, use;
        std::string stmt;

        value_type(Metadata const& _add, Metadata const& _del,
                   Metadata const& _use, std::string const& _stmt)
            : add(_add), del(_del), use(_use), stmt(_stmt) {}
    };

    using key_type =
        std::pair<unsigned long long,
                  std::pair<unsigned long long, unsigned long long>>;

    static unsigned long long hash_metadata(Metadata const& info);
    static key_type get_key(Metadata const& add, Metadata const& del,
                            Metadata const& use, std::string const&);
    static bool mapping_stmt(value_type const & target, value_type & to_trans);

    void put(Metadata const& add, Metadata const& del, Metadata const& use,
             std::string const& stmt);
    void put(value_type const & value);

    std::vector<value_type>& get(Metadata const& add, Metadata const& del,
                                 Metadata const& use, std::string const& stmt);
    std::vector<value_type>& get(value_type const & value);

   private:
    std::map<key_type, std::vector<value_type>> maps;
};