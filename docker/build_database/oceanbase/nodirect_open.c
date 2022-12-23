#define _GNU_SOURCE
#include <dlfcn.h>
#include <fcntl.h>
#include <stdarg.h>
typedef int (*orig_open_f_type)(const char *pathname, int flags, ...);
int open(const char *pathname, int flags, ...) {
    static orig_open_f_type orig_open;
    if (!orig_open) {
        orig_open = (orig_open_f_type)dlsym(RTLD_NEXT, "open");
    }

    va_list pArgs;
    va_start(pArgs, flags);
    mode_t mode = va_arg(pArgs, mode_t);
    va_end(pArgs);

    return orig_open(pathname, flags & ~O_DIRECT, mode);
}
