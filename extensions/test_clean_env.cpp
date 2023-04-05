#include "../include/utils_linux.hh"
#include <stdlib.h>
#include <stdio.h>
#include <iostream>
#include <cassert>

int main() {
    setenv("test_env", "1", true);
    setenv("test_env2", "2", true);
    assert(getenv("test_env") == std::string("1"));
    assert(getenv("test_env2") == std::string("2"));
    UtilsLinux::clean_envs("test_env2 test_env");
    assert(getenv("test_env") == NULL);
    assert(getenv("test_env2") == NULL);

    setenv("test_env", "11", true);
    setenv("test_env2", "22", true);
    assert(getenv("test_env") == std::string("11"));
    assert(getenv("test_env2") == std::string("22"));
    UtilsLinux::clean_envs("test_env2 test_env");
    assert(getenv("test_env") == NULL);
    assert(getenv("test_env2") == NULL);

    return 0;
}