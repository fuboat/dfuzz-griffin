#ifndef LOGGING_OUTPUT_HH
#define LOGGING_OUTPUT_HH
#include <iostream>

void set_debug_verbose_level(int level);
bool LOG_CHECK(int level);
int get_debug_verbose_level();

#define LOG_(x) LOG_CHECK(x) && std::cout
#define INIT_QUIET_AS() int __quiet_as_old_value
#define QUIET_AS(v)                                       \
    {                                                     \
        __quiet_as_old_value = get_debug_verbose_level(); \
        if (__quiet_as_old_value < v) {                   \
            set_debug_verbose_level(0);                   \
        }                                                 \
    }
#define RESET_QUIET_AS() \
    { set_debug_verbose_level(__quiet_as_old_value); }

#endif 