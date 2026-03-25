#ifndef UTILS_SHMID
#define UTILS_SHMID
#include <sys/shm.h>
#include <iostream>

namespace UtilsShmid {

// return -1 if fails, else return shm id.
int create_shm_space(size_t map_size);
void * get_ptr_by_shmid(int shmid);
size_t get_size_by_shmid(int shmid);
int close_shm_by_id(int shmid);
void close_shm_with_current_process_end(int shmid);
unsigned long long checksum(void* shm_ptr, size_t map_size);
int calc_covered_bytes(uint8_t * map_ptr, int map_size);

// Convert all non-zero values into 1. In other words, make the array become 0/1 only.
void normalize_bytes(uint8_t * map_ptr, int map_size);

}

#endif
