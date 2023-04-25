#include <dlfcn.h>

#include <iostream>

// extern "C" void test() {
//     fprintf(stderr, "I am from test_dlopen.\n");
// }

int main(int argc, char ** argv) {

    if (argc != 2) {
        std::cerr << "Please set $1 as the shared library to open." << std::endl;
    }

    void * handle = dlopen(argv[1], RTLD_NOW | RTLD_GLOBAL);
    if (handle == NULL) {
        fprintf(stderr, "[ERROR] %s\n", dlerror());
        exit(1);
    }

    // test();

    dlclose(handle);

    return 0;
}

