#include "file_utils.hh"

#include <dlfcn.h>
#include <string>
#include <iostream>

using namespace std;

typedef void *(*afl_custom_init_t)(void *);
typedef size_t (*afl_custom_fuzz_t)(void *data, uint8_t *buf, size_t buf_size,
                                    uint8_t **out_buf, uint8_t *add_buf,
                                    size_t add_buf_size,  // add_buf can be NULL
                                    size_t max_size);
typedef unsigned int (*afl_custom_fuzz_count_t)(void *data,
                                                const unsigned char *buf,
                                                size_t buf_size);
typedef void (*afl_custom_deinit_t)(void *data);

int main(int argc, char ** argv) {
    
    if (argc != 3) {
        printf("Usage: %s <custom_mutator_library_path> <seed_dir>", argv[0]);
        exit(1);
    }

    string customMutatorLibraryPath = argv[1];
    string seedDir = argv[2];

    void * handle = dlopen(customMutatorLibraryPath.data(), RTLD_NOW);

    if (!handle) {
        cerr << dlerror() << endl;
        return 1;
    }

    afl_custom_init_t afl_custom_init = (afl_custom_init_t) dlsym(handle, "afl_custom_init");
    afl_custom_fuzz_t afl_custom_fuzz = (afl_custom_fuzz_t) dlsym(handle, "afl_custom_fuzz");
    afl_custom_deinit_t afl_custom_deinit = (afl_custom_deinit_t) dlsym(handle, "afl_custom_deinit");
    afl_custom_fuzz_count_t afl_custom_fuzz_count = (afl_custom_fuzz_count_t) dlsym(handle, "afl_custom_fuzz_count");

    std::vector<std::string> testsuite;
    FileUtils::get_testsuite(seedDir, testsuite);

    uint8_t *out_buf;

    void *mutator = afl_custom_init(NULL);

    while (1) {
        // void *mutator = afl_custom_init(NULL);

        std::cerr << "enter a char to start mutation" << std::endl;

        getchar();

        auto begin = clock();

        for (const auto &testcase : testsuite) {
          
            int fuzz_count = 1;

            if (afl_custom_fuzz_count != NULL) {
                fuzz_count = afl_custom_fuzz_count(
                    mutator, (unsigned char *)testcase.data(), testcase.size());
            }

            for (int i = 0; i < fuzz_count; ++i) {
                size_t output_size =
                    afl_custom_fuzz(mutator, (uint8_t *)testcase.data(),
                                    testcase.size(), &out_buf, NULL, 0, 0);
            }
        }

        auto time_cost_second = (double)(clock() - begin) / CLOCKS_PER_SEC;

        std::cerr << "time cost: " << time_cost_second << "s" << std::endl;

        // std::cerr << "enter a char to deconstruct" << std::endl;

        // getchar();

        // std::cerr << "enter a char to init mutator" << std::endl;

        // getchar();
        getchar();

        break;
    }

    if (afl_custom_deinit != NULL) {
        afl_custom_deinit(mutator);
    }

    getchar();

    return 0;
}