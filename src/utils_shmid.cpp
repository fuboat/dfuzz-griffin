#include "../include/utils_shmid.hh"
#include <unistd.h>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <sys/signal.h>

namespace UtilsShmid {
int create_shm_space(size_t map_size) {
    int shm_id = shmget(IPC_PRIVATE, map_size, IPC_CREAT | IPC_EXCL | 0777);
    if (shm_id < 0) {
        throw std::runtime_error(std::string(__FILE__) + ":" + std::to_string(__LINE__) + " create shmid failed.");
    }
    return shm_id;
}
void* get_ptr_by_shmid(int shmid) {
    return shmat(shmid, NULL, 0);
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

        for (int i = 3; i < max_fd; ++ i) {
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
        return ;
    }
}

unsigned long long checksum(void* shm_ptr, size_t map_size) {
    return 0;
}
}  // namespace UtilsShmid