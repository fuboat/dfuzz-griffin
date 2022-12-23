#include "../include/metadata_hash_table.hh"
#include "../include/utils.hh"

unsigned long long Metadata3HashTable::hash_metadata(Metadata const& info) {

    unsigned long long hash_v = 0;

    for (const auto& row : info.rows_1type_2name) {
        hash_v = ((hash_v * 299) + (row.type + 2)) % 10000000000037;
    }

    return hash_v;
}

Metadata3HashTable::key_type Metadata3HashTable::get_key(
    Metadata const& add, Metadata const& del, Metadata const& use,
    std::string const&) {
    auto hash_add = hash_metadata(add);
    auto hash_del = hash_metadata(del);
    auto hash_use = hash_metadata(use);
    return std::make_pair(hash_add, std::make_pair(hash_del, hash_use));
}

void Metadata3HashTable::put(Metadata const& add, Metadata const& del,
                             Metadata const& use, std::string const& stmt) {
    maps[get_key(add, del, use, stmt)].push_back(value_type(add, del, use, stmt));
}

void Metadata3HashTable::put(value_type const& value) {
    put(value.add, value.del, value.use, value.stmt);
}

std::vector<Metadata3HashTable::value_type>& Metadata3HashTable::get(
    Metadata const& add, Metadata const& del, Metadata const& use,
    std::string const& stmt) {
    return maps[get_key(add, del, use, stmt)];
}

bool Metadata3HashTable::mapping_stmt(
    Metadata3HashTable::value_type const& target,
    Metadata3HashTable::value_type& old) {
    Metadata target_all, old_all;

    for (auto row : target.add.rows) {
        target_all.addMetadataRow(row);
    }
    for (auto row : target.del.rows) {
        row.type += 100;
        target_all.addMetadataRow(row);
    }
    for (auto row : target.use.rows) {
        row.type += 200;
        target_all.addMetadataRow(row);
    }

    for (auto row : old.add.rows) {
        old_all.addMetadataRow(row);
    }
    for (auto row : old.del.rows) {
        row.type += 100;
        old_all.addMetadataRow(row);
    }
    for (auto row : old.use.rows) {
        row.type += 200;
        old_all.addMetadataRow(row);
    }

    using name_t = int;

    std::unordered_map<name_t, name_t> mapping_map_version;

    auto it_target = target_all.rows_1type_2name.begin();
    auto it_old = old_all.rows_1type_2name.begin();

    for (; it_target != target_all.rows_1type_2name.end() &&
           it_old != old_all.rows_1type_2name.end();
         ++it_target, ++it_old) {
        
        if (it_target->type == it_old->type) {
            mapping_map_version[it_old->name] = it_target->name;
        } else {
            return false;
        }
    }

    std::string stmt;

    ::mapping_stmt(old.stmt, mapping_map_version, stmt);

    old.stmt = stmt;

    return true;
}