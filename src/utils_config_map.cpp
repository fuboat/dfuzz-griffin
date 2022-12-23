#include "../include/utils_config_map.hh"
#include "../include/utils_string.hh"
#include "../include/logging_output.hh"
#include <boost/algorithm/string.hpp>

namespace UtilsConfigMap {

    using namespace std;

    const char * SQLSIM_INI_CLIENT_ID_TOKEN = "ClientIdToken";
    const char * SQLSIM_RESET_BASH_SCRIPT_TOKEN = "ResetBashScriptToken";

    ConfigMap convert_config_map_with_id(ConfigMap const & config_map, string const & id_token, int id) {
        ConfigMap result;

        LOG_(5) << "[Config Map Util] covert_config_map_with_id (3) " << id << std::endl;

        for (const auto & p : config_map) {
            result[p.first] = boost::replace_all_copy(p.second, id_token, to_string(id));

            LOG_(5) << "[Config Map Util] Replace config text: rule [[["
                    << id_token << "->" << id << "]]], from [[["
                    << std::string(p.first) << "=" << p.second << "]]] to [[["
                    << std::string(p.first) << "=" << result[p.first] << "]]]"
                    << endl;
        }

        return result;
    }

    ConfigMap convert_config_map_with_id(ConfigMap const & config_map, int id) {
        return convert_config_map_with_id(config_map, config_map.at(SQLSIM_INI_CLIENT_ID_TOKEN), id);
    }
}