#include "../include/utils_linux.hh"
#include "../include/utils_string.hh"

#include <stdlib.h>

namespace UtilsLinux {
void clean_envs(std::string const & envs_to_clean) {
    clean_envs(UtilsString::split_string(envs_to_clean, " "));
}

void clean_envs(std::vector<std::string> envs_to_clean) {
    for (const auto & env : envs_to_clean) {
        clean_env(env);
    }
}

void clean_env(std::string const & env_to_clean) {
    if (!env_to_clean.empty()) {
        unsetenv(env_to_clean.c_str());
    }
}
}  // namespace UtilsLinux