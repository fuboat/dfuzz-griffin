#include "../include/utils_shmid.hh"
#include <unistd.h>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <sys/signal.h>
#include <boost/functional/hash.hpp>

namespace UtilsShmid {
int create_shm_space(size_t map_size) {
    int shm_id = shmget(IPC_PRIVATE, map_size, IPC_CREAT | IPC_EXCL | 0777);
    if (shm_id < 0) {
        throw std::runtime_error(std::string(__FILE__) + ":" + std::to_string(__LINE__) + " create shmid failed.");
    }
    return shm_id;
}

void *get_ptr_by_shmid(int shmid) {
    return shmat(shmid, NULL, 0);
}

size_t get_size_by_shmid(int shmid) {
    struct shmid_ds ds;
    if (shmctl(shmid, IPC_STAT, &ds) < 0) {
        throw std::runtime_error(std::string(__FILE__) + ":" + std::to_string(__LINE__) +
                                 " shmctl IPC_STAT failed.");
    }
    return ds.shm_segsz;
}

int close_shm_by_id(int shmid) {
    return shmctl(shmid, IPC_RMID, NULL);
}

void close_shm_with_current_process_end(int shmid) {

    int p[2];

    pipe(p);

    pid_t pid = fork();

    if (pid == 0) {
        close(p[1]);
        setsid();

        int max_fd = sysconf(_SC_OPEN_MAX);

        for (int i = 3; i < max_fd; ++i) {
            if (i != p[0]) {
                close(i);
            }
        }

        char buf[100];
        read(p[0], buf, 100);
        shmctl(shmid, IPC_RMID, NULL);
        kill(getpid(), SIGKILL);
    } else {
        close(p[0]);
        return;
    }
}

int calc_covered_bytes(uint8_t * map_ptr, int map_size) {
    int total = 0;

    for (int i = 0; i < map_size; ++ i) {
        if (map_ptr[i]) {
            ++ total;
        }
    }

    return total;
}

void normalize_bytes(uint8_t * map_ptr, int map_size) {
    for (int i = 0; i < map_size; ++ i) {
        map_ptr[i] = !!map_ptr[i];
    }
}

unsigned long long checksum(void *shm_ptr, size_t map_size) {
    auto chksum = boost::hash_range((unsigned char*) shm_ptr, (unsigned char*) shm_ptr + map_size);
    return chksum;
}
}  // namespace UtilsShmid
