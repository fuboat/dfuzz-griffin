add_library(trimmer_bf MODULE trimmer_bruteforce.cpp trimmer_bruteforce.hh trimmer_interface.hh
        trimmer_bf.cpp)
target_link_libraries(trimmer_bf sqlsim ${EXTRA_LIBS})