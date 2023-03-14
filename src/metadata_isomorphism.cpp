#include "../include/metadata.hh"
#include "../include/utils.hh"
#include <sstream>
#include <memory>

namespace MetadataIsomorphism {

struct MetadataItemNode {
    std::vector<std::shared_ptr<MetadataItemNode> > child_nodes;
    Metadata::MetadataRow info;
};

std::string metadata_item_to_isomorphism_flag(Metadata const& metadata,
                                                name_t item_name,
                                                std::set<name_t> & visited_items,
                                                MetadataItemNode & node) {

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

    if (lft == rht) {
        // no such item.
        return "";
    } else {

        std::string ret = "";

        auto const & item = *lft;

        node.info = item;
        ret += "(";
        ret += type_to_string(item.type);

        // find it all children, and add them to the flag.

        auto child_lft = metadata.rows_1parent_name_2type_3name.lower_bound(
            Metadata::MetadataRow(item_name, Metadata::type_token_min,
                                  Metadata::name_token_min));
        auto child_rht = metadata.rows_1parent_name_2type_3name.upper_bound(
            Metadata::MetadataRow(item_name, Metadata::type_token_max,
                                  Metadata::name_token_max));

        std::vector<std::string> child_flags;

        for (auto it = child_lft; it != child_rht; ++ it) {
            auto child_item_node = std::make_shared<MetadataItemNode>();
            auto child_flag = metadata_item_to_isomorphism_flag(
                metadata, it->name, visited_items, *child_item_node);
            child_flags.push_back(std::move(child_flag));
            node.child_nodes.push_back(child_item_node);
        }

        std::sort(child_flags.begin(), child_flags.end());

        for (const auto & child_flag : child_flags) {
            ret += child_flag;
        }

        ret += ")";

        return ret;
    }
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

bool mapping_metadata(Metadata const &src, Metadata const & template_metadata, Metadata & dest) {
    dest = Metadata();

    const auto & tpl = template_metadata;

    std::set<name_t> src_visited_items, tpl_visited_items;
    MetadataItemNode src_node, tpl_node;

    auto src_flag = metadata_item_to_isomorphism_flag(
        src, Metadata::npos, src_visited_items, src_node);
    auto tpl_flag = metadata_item_to_isomorphism_flag(
        tpl, Metadata::npos, tpl_visited_items, tpl_node);

    if (src_flag != tpl_flag) {
        return false;
    }

    // TODO
    assert(false);

    return true;
}

}  // namespace MetadataIsomorphism