static int debug_verbose_level = 0;

void set_debug_verbose_level(int level) {
    debug_verbose_level = level;
}

int get_debug_verbose_level() {
    return debug_verbose_level;
}

bool LOG_CHECK(int level) {
    return level <= debug_verbose_level;
}
