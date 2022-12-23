#ifndef INI_UTILS_v2_HH
#define INI_UTILS_v2_HH

#include <string>
#include <map>
#include "../include/utils_config_map.hh"

namespace UtilsIni_v2 {
struct IniParser {

    IniParser(std::string const& ini_content);
    bool get(std::string const& key, std::string& value) const;
    void set(std::string const& key, std::string const& value);
    UtilsConfigMap::ConfigMap const& get_map() const;
    UtilsConfigMap::ConfigMap const get_sub_map_by_prefix(
        std::string const& pre) const;
    void replace_substr_in_values(std::string const& from,
                                  std::string const& to);

   private:
    UtilsConfigMap::ConfigMap kv_map;
};
}  // namespace UtilsIni_v2

#endif
