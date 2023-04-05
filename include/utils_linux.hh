#include <string>
#include <vector>

namespace UtilsLinux {

    /* clean env.
     * example: clean_env("LD_PRELOAD LD_LIBRARY_PATH"), will unset 'LD_PRELOAD' and 'LD_LIBRARY_PATH'. 
     */
    void clean_envs(std::string const & envs_to_clean);
    void clean_envs(std::vector<std::string> envs_to_clean);
    void clean_env(std::string const & env_to_clean);
}