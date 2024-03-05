cmake_minimum_required(VERSION 3.16)

option(BUILD_SHARED_LIBS "Build dynamic libraries" OFF)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# force compiler
set(GRIFFIN_C_COMPILER clang-12)
set(GRIFFIN_CXX_COMPILER clang++-12)
set(GRIFFIN_LD ld.lld-12)
set(GRIFFIN_LLVM_CONFIG llvm-config-12)
# set(CMAKE_C_COMPILER ${GRIFFIN_C_COMPILER})
# set(CMAKE_CXX_COMPILER ${GRIFFIN_CXX_COMPILER})
project(griffin)

# set all code as PIC
set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(CMAKE_BUILD_RPATH /workspace/bld_griffin_dynamic)

find_library(JEMALLOC_LIBRARY NAMES jemalloc)

if (NOT JEMALLOC_LIBRARY)
    message(FATAL_ERROR "jemalloc not found")
else()
    message(STATUS "jemalloc found at ${JEMALLOC_LIBRARY}")
endif()

set(EXTRA_LIBS odbc odbcinst pthread dl boost_serialization boost_regex boost_program_options pq ssl crypto)

# with or without quote, that's a difference
set(GRIFFIN_LDFLAGS "${GRIFFIN_LDFLAGS} -g")
set(AUTODRIVER_LDFLAGS ${AUTODRIVER_LDFLAGS} -lodbc -lodbcinst -lpthread -ldl -lboost_serialization -lboost_regex -lboost_program_options -lpq -lssl -lcrypto -g)
set(CMAKE_EXE_LINKER_FLAGS ${GRIFFIN_LDFLAGS})
set(CMAKE_MODULE_LINKER_FLAGS ${GRIFFIN_LDFLAGS})

include_directories(${CMAKE_SOURCE_DIR}/include/)

# don't be lazy, add source files one by one please
# you can do it with `cat **/*.{cc,cpp}<TAB>`
# libsqlsim.a

if(BUILD_SHARED_LIBS)
    # Build a dynamic library
    set(GRIFFIN_LIBRARY_TYPE "SHARED")
else()
    # Build a static library
    set(GRIFFIN_LIBRARY_TYPE "STATIC")
endif()

add_library(sqlsim ${GRIFFIN_LIBRARY_TYPE}
    src/colorful_testcase.cpp
    src/config_reader.cpp 
    src/file_utils.cpp 
    src/ini_utils.cpp 
    src/logging_output.cpp 
    src/low_up_mark.cpp 
    src/mapping_utils.cpp 
    src/metadata.cpp 
    src/metadata_hash_table.cpp 
    src/serialization_utils.cpp 
    src/stmt_generator.cpp 
    src/testcase_renamer.cpp 
    src/utils.cpp 
    src/utils_config_map.cpp 
    src/utils_coverage_of_errmsg.cpp
    src/utils_function_format.cpp
    src/utils_function_hook/hook_mysql.cpp
    src/utils_function_import.cpp
    src/utils_function_interactive.cpp
    src/utils_function_struct.cpp 
    src/utils_function_sql.cpp
    src/utils_ini_v2.cpp
    src/utils_linux.cpp 
    src/utils_metadata_version.cpp 
    src/utils_network.cpp 
    src/utils_odbc.cpp 
    src/utils_odbc_timeout.cpp
    src/utils_shmid.cpp 
    src/utils_string.cpp 
    src/utils_timeout.cpp
    src/metadata_persistent_storage.cpp
    src/metadata_persistent_storage_fast.cpp 
    src/metadata_isomorphism.cpp
    src/odbcclient_wrapper.cpp
    src/uni_clientsProcessor.cpp
        src/utils_trim/trim_via_afl_coverage.cpp
        include/utils_trim/trim_via_afl_coverage.hh
        src/utils_trim/trimmer_bruteforce.cpp
        include/utils_trim/trimmer_bruteforce.hh
        include/utils_trim/trimmer_interface.hh
)

# target_link_libraries(sqlsim PUBLIC ${GRIFFIN_LIBRARY} ${EXTRA_LIBS})

# build extensions
add_subdirectory(extensions)

# build mutators
add_subdirectory(custom_mutator)

include(ExternalProject)

# build afl++ lego
set(LEGO_MAP_SIZE_DEFAULT_VALUE 263000)
add_subdirectory(aflpp_dependencies)

# build autodriver v2
add_executable(autodriver_odbc_v2 autodriver_odbc/autodriver_odbc_v2.cpp)
target_link_libraries(autodriver_odbc_v2 sqlsim ${EXTRA_LIBS})

add_library(afl_map STATIC
    autodriver_odbc/afl_map.cpp
)   

# build autodriver v5
add_custom_command(OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp
    DEPENDS dep_aflpp_lego sqlsim ${CMAKE_CURRENT_SOURCE_DIR}/autodriver_odbc/autodriver_odbc_v5_aflpp.cpp
    COMMAND ${CMAKE_CURRENT_BINARY_DIR}/aflpp_dependencies/AFLplusplus-LEGO/bin/afl-clang-fast++ -c
        ${CMAKE_CURRENT_SOURCE_DIR}/autodriver_odbc/autodriver_odbc_v5_aflpp.cpp
        -o ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp.o
    
    COMMAND ${CMAKE_CURRENT_BINARY_DIR}/aflpp_dependencies/AFLplusplus-LEGO/bin/afl-clang-fast++
        -o ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp
        ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp.o
        ${AUTODRIVER_LDFLAGS}
        -L${CMAKE_CURRENT_BINARY_DIR} 
        -lafl_map
        -lsqlsim
        -Wl,-rpath,/workspace/bld_griffin_dynamic
        -Wl,-rpath,${CMAKE_BINARY_DIR}
     
    COMMENT "Building afl-clang-fast++ executable autodriver_odbc_v5_aflpp"
)

# make v5 to be dependable
add_custom_target(autodriver_odbc_v5_aflpp_bin
    DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp
)
# make v5 build, disguise as a dependency of v2
add_dependencies(autodriver_odbc_v2 autodriver_odbc_v5_aflpp_bin)
