#ifndef UTILS_SHMID
#define UTILS_SHMID
#include <sys/shm.h>

namespace UtilsShmid {

    // return -1 if faile, else return shm id.
    int create_shm_space(size_t map_size);
    void * get_ptr_by_shmid(int shmid);
    int close_shm_by_id(int shmid);
    void close_shm_with_current_process_end(int shmid);
}

#endif