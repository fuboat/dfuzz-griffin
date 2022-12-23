#include <cstdio>
#include <cstdlib>
#include <cctype>
#include <stdint.h>

extern "C" void *afl_custom_init(void *afl) { return NULL; }

extern "C" size_t afl_custom_post_process(void *data, unsigned char *buf,
                                          size_t buf_size,
                                          unsigned char **out_buf) {
    static bool already_set_shm = false;

    if (!already_set_shm) {
        FILE * f = fopen("/tmp/wait_for_shmid", "w");
        fprintf(f, "%s", getenv("__AFL_SHM_ID"));
        fclose(f);

        // f = fopen("/tmp/wait_for_fuzz_shmid", "w");
        // fprintf(f, "%s", getenv("__AFL_SHM_FUZZ_ID")? getenv("__AFL_SHM_FUZZ_ID") : "");
        // fclose(f);

        fprintf(
            stderr,
            "__AFL_SHM_ID=%s, please set the shm id to this number when start "
            "afl-qemu-trace.\nInput [Y/y] to represent you set the shm id "
            "successfully, the other chars for failure.",
            getenv("__AFL_SHM_ID"));

        // fprintf(
        //     stderr,
        //     "__AFL_SHM_ID=%s, __AFL_SHM_FUZZ_ID=%s, please set the shm id to this number when start "
        //     "afl-qemu-trace.\nInput [Y/y] to represent you set the shm id "
        //     "successfully, the other chars for failure.",
        //     getenv("__AFL_SHM_ID"), getenv("__AFL_SHM_FUZZ_ID"));

        char c = getchar();
        if (c == 'Y' || c == 'y') {
            already_set_shm = true;
        }
    }
    *out_buf = buf;
    return buf_size;
}

extern "C" void afl_custom_deinit(void *) {}
