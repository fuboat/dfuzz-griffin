#include "../include/utils_shmid.hh"
#include <iostream>
#include <cassert>
#include <cstring>

int calc_covered_bytes(uint8_t * map_ptr, int map_size) {
    int total = 0;

    for (int i = 0; i < map_size; ++ i) {
        if (map_ptr[i]) {
            ++ total;
        }
    }

    return total;
}

int main(int argc, char ** argv) {

    if (argc != 2 && argc != 3) {
        std::cerr << "please set the $1 as the map size for shm, optional $2 as outside shm_id." << std::endl;
        exit(1);
    }

    int map_size, shm_id, outside_shm_id;
    uint8_t * map_ptr;
    
    map_size = atoi(argv[1]);
    outside_shm_id = argc == 3? atoi(argv[2]) : -1;

    assert(map_size > 0);
    
    shm_id = outside_shm_id == -1? UtilsShmid::create_shm_space(map_size) : outside_shm_id;
    map_ptr = (uint8_t*) UtilsShmid::get_ptr_by_shmid(shm_id);

    std::cerr << "test read the shm...";

    uint8_t i_begin = map_ptr[0];
    uint8_t i_end = map_ptr[map_size - 1];

    std::cerr << "map_ptr[0] = " << i_begin << ", map_ptr[map_size - 1] = " << i_end << "... OK." << std::endl;

    std::string linestr;

    while (std::getline(std::cin, linestr)) {
        if (linestr == "CLEAN") {
            memset(map_ptr, 0, map_size);
        } else {
            int covered;
            double cover_ratio;

            covered = calc_covered_bytes(map_ptr, map_size);
            cover_ratio = 1.0 * covered / map_size;

            fprintf(stderr,
                    "cover ratio = %.4f, covered bytes = %d, map size = %d, "
                    "shm id = %d",
                    cover_ratio, covered, map_size, shm_id);
        }
    }

    if (outside_shm_id == -1) {
        UtilsShmid::close_shm_by_id(shm_id);
    }

    return 0;
}