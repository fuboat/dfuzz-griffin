#include "../include/metadata_isomorphism.hh"

#include <memory>
#include <sstream>

#include "../include/metadata.hh"
#include "../include/utils.hh"
#include "../include/logging_output.hh"

namespace MetadataIsomorphism {

struct MetadataItemNode {
    std::vector<std::shared_ptr<MetadataItemNode> > child_nodes;
    Metadata::MetadataRow info;
};

std::string metadata_item_to_isomorphism_flag(
    metadata_add_del_use_t const& metadata_tuple, name_t item_name,
    std::set<name_t>& visited_items, MetadataItemNode& node) {
    if (visited_items.count(item_name)) {
        return "";
    }

    visited_items.insert(item_name);

    const Metadata* metadatas[] = {&std::get<0>(metadata_tuple),
                                   &std::get<1>(metadata_tuple),
                                   &std::get<2>(metadata_tuple)};

    // For this item, what operations this metadata does?

    std::vector<int> operations;
    std::vector<Metadata::MetadataRow> item_rows;

    for (int i = 0; i < 3; ++i) {
        const auto& metadata = *(metadatas[i]);

        auto lft = metadata.rows_1name_2type_3parent_name.lower_bound(
            Metadata::MetadataRow(Metadata::name_token_min,
                                  Metadata::type_token_min, item_name));
        auto rht = metadata.rows_1name_2type_3parent_name.upper_bound(
            Metadata::MetadataRow(Metadata::name_token_max,
                                  Metadata::type_token_max, item_name));

        if (lft != rht) {
            operations.push_back(i);
            item_rows.push_back(*lft);
        }
    }

    // check item valid.

    bool is_item_valid = true;

    if (operations.empty()) {
        is_item_valid = false;
    } else {
        assert(item_rows.size());

        for (const auto& item_row : item_rows) {
            if (item_row.name != item_rows.back().name ||
                item_row.type != item_rows.back().type ||
                item_row.parent_name != item_rows.back().parent_name) {
                is_item_valid = false;
            }
        }
    }

    if (item_name != Metadata::npos && !is_item_valid) {
        // no such item.
        return "";
    } else {
        std::string ret = "";

        if (item_name != Metadata::npos) {
            auto item = item_rows.back();
            node.info = item;
            ret += "(";
            ret += type_to_string(item.type);
        } else {
            ret += "(";
        }

        for (const auto& op : operations) {
            ret += std::to_string(op);
        }

        // find it all children, and add them to the flag.

        std::vector<name_t> child_item_names;

        for (int i = 0; i < 3; ++i) {
            const auto& metadata = *metadatas[i];
            auto child_lft = metadata.rows_1parent_name_2type_3name.lower_bound(
                Metadata::MetadataRow(item_name, Metadata::type_token_min,
                                      Metadata::name_token_min));
            auto child_rht = metadata.rows_1parent_name_2type_3name.upper_bound(
                Metadata::MetadataRow(item_name, Metadata::type_token_max,
                                      Metadata::name_token_max));

            for (auto it = child_lft; it != child_rht; ++it) {
                child_item_names.push_back(it->name);
            }
        }

        child_item_names.resize(
            std::unique(child_item_names.begin(), child_item_names.end()) -
            child_item_names.begin());

        std::vector<std::pair<std::string, std::shared_ptr<MetadataItemNode> > >
            child_flags;

        for (auto child_item_name : child_item_names) {
            auto child_item_node = std::make_shared<MetadataItemNode>();
            auto child_flag = metadata_item_to_isomorphism_flag(
                metadata_tuple, child_item_name, visited_items,
                *child_item_node);
            child_flags.push_back(
                std::make_pair(std::move(child_flag), child_item_node));
        }

        std::sort(child_flags.begin(), child_flags.end());

        for (const auto& child_flag : child_flags) {
            ret += child_flag.first;
            node.child_nodes.push_back(child_flag.second);
        }

        ret += ")";

        return ret;
    }
}

std::string metadata_item_to_isomorphism_flag(Metadata const& metadata,
                                              name_t item_name,
                                              std::set<name_t>& visited_items,
                                              MetadataItemNode& node) {
    if (visited_items.count(item_name)) {
        return "";
    }

    visited_items.insert(item_name);

    auto lft = metadata.rows_1name_2type_3parent_name.lower_bound(
        Metadata::MetadataRow(Metadata::name_token_min,
                              Metadata::type_token_min, item_name));
    auto rht = metadata.rows_1name_2type_3parent_name.upper_bound(
        Metadata::MetadataRow(Metadata::name_token_max,
                              Metadata::type_token_max, item_name));

    if (item_name != Metadata::npos && lft == rht) {
        // no such item.
        return "";
    } else {
        std::string ret = "";

        if (item_name != Metadata::npos) {
            auto const& item = *lft;
            node.info = item;
            ret += "(";
            ret += type_to_string(item.type);
        } else {
            ret += "(";
        }

        // find it all children, and add them to the flag.

        auto child_lft = metadata.rows_1parent_name_2type_3name.lower_bound(
            Metadata::MetadataRow(item_name, Metadata::type_token_min,
                                  Metadata::name_token_min));
        auto child_rht = metadata.rows_1parent_name_2type_3name.upper_bound(
            Metadata::MetadataRow(item_name, Metadata::type_token_max,
                                  Metadata::name_token_max));

        std::vector<std::pair<std::string, std::shared_ptr<MetadataItemNode> > >
            child_flags;

        for (auto it = child_lft; it != child_rht; ++it) {
            auto child_item_node = std::make_shared<MetadataItemNode>();
            auto child_flag = metadata_item_to_isomorphism_flag(
                metadata, it->name, visited_items, *child_item_node);
            child_flags.push_back(
                std::make_pair(std::move(child_flag), child_item_node));
        }

        std::sort(child_flags.begin(), child_flags.end());

        for (const auto& child_flag : child_flags) {
            ret += child_flag.first;
            node.child_nodes.push_back(child_flag.second);
        }

        ret += ")";

        return ret;
    }
}

std::string metadata_to_isomorphism_flag(
    metadata_add_del_use_t const& metadata) {
    std::set<name_t> visited_items;
    MetadataItemNode node;

    return metadata_item_to_isomorphism_flag(metadata, Metadata::npos,
                                             visited_items, node);
}

/*
    将元数据转换成一个字符串。
    该字符串相同的元数据，则其同构。
*/
std::string metadata_to_isomorphism_flag(Metadata const& metadata) {
    std::set<name_t> visited_items;
    MetadataItemNode node;

    return metadata_item_to_isomorphism_flag(metadata, Metadata::npos,
                                             visited_items, node);
}

bool construct_mapping_from_node(MetadataItemNode const& src,
                                 MetadataItemNode const& tpl,
                                 std::map<name_t, name_t>& mapping) {
    if (src.info.type != tpl.info.type) {
        return false;
    }

    if (src.child_nodes.size() != tpl.child_nodes.size()) {
        std::cout << src.child_nodes.size() << std::endl;
        std::cout << tpl.child_nodes.size() << std::endl;
        return false;
    }

    mapping[src.info.name] = tpl.info.name;

    for (int i = 0; i < (int)src.child_nodes.size(); ++i) {
        auto succ = construct_mapping_from_node(
            *(src.child_nodes.at(i)), *(tpl.child_nodes.at(i)), mapping);
        
        if (!succ) {
            return false;
        }
    }

    return true;
}

bool mapping_metadata(metadata_add_del_use_t const& src,
                      metadata_add_del_use_t const& template_metadata,
                      metadata_add_del_use_t& dest) {
    std::map<name_t, name_t> mapping;

    return mapping_metadata(src, template_metadata, dest, mapping);
}

bool mapping_metadata(metadata_add_del_use_t const& src,
                      metadata_add_del_use_t const& template_metadata,
                      metadata_add_del_use_t& dest,
                      std::map<name_t, name_t> & mapping) {
    dest = metadata_add_del_use_t();
    mapping.clear();

    const auto& tpl = template_metadata;

    std::set<name_t> src_visited_items, tpl_visited_items;
    MetadataItemNode src_node, tpl_node;

    auto src_flag = metadata_item_to_isomorphism_flag(
        src, Metadata::npos, src_visited_items, src_node);
    auto tpl_flag = metadata_item_to_isomorphism_flag(
        tpl, Metadata::npos, tpl_visited_items, tpl_node);

    if (src_flag != tpl_flag) {
        return false;
    }

    auto succ = construct_mapping_from_node(src_node, tpl_node, mapping);

    if (!succ) {
        LOG_(3) << "[WARNING] Failed to contruct mapping from metadata node."
                << std::endl;
        LOG_(3) << "src_flag: " << src_flag << std::endl;
        LOG_(3) << "tpl_flag: " << tpl_flag << std::endl;

        LOG_(3) << "src: " << src << std::endl << "tpl: " << tpl << std::endl;
        return false;
    }

#define MAPPING(T)                                                           \
    for (const auto& row : std::get<0>(src).rows) {                          \
        std::get<0>(dest).addMetadataRow(mapping[row.parent_name], row.type, \
                                         mapping[row.name]);                 \
    }

    MAPPING(0);
    MAPPING(1);
    MAPPING(2);
#undef MAPPING

    mapping.erase(Metadata::npos);

    return true;

}

bool mapping_metadata(Metadata const& src, Metadata const& template_metadata,
                      Metadata& dest, std::map<name_t, name_t> & mapping) {
    dest = Metadata();
    mapping.clear();

    const auto& tpl = template_metadata;

    std::set<name_t> src_visited_items, tpl_visited_items;
    MetadataItemNode src_node, tpl_node;

    auto src_flag = metadata_item_to_isomorphism_flag(
        src, Metadata::npos, src_visited_items, src_node);
    auto tpl_flag = metadata_item_to_isomorphism_flag(
        tpl, Metadata::npos, tpl_visited_items, tpl_node);

    if (src_flag != tpl_flag) {
        return false;
    }

    auto succ = construct_mapping_from_node(src_node, tpl_node, mapping);

    if (!succ) {
        std::cerr << "[WARNING] Failed to contruct mapping from metadata node." << std::endl;
        return false;
    }

    for (const auto & row : src.rows) {
        dest.addMetadataRow(mapping[row.parent_name], row.type,
                            mapping[row.name]);
    }

    mapping.erase(Metadata::npos);

    return true;
}

bool mapping_metadata(Metadata const& src, Metadata const& template_metadata,
                      Metadata& dest) {
    std::map<name_t, name_t> mapping;
    return mapping_metadata(src, template_metadata, dest, mapping);
}

}  // namespace MetadataIsomorphism