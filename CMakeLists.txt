cmake_minimum_required(VERSION 3.16)

# force compiler
set(GRIFFIN_C_COMPILER clang-12)
set(GRIFFIN_CXX_COMPILER clang++-12)
set(GRIFFIN_LD ld.lld-12)
set(GRIFFIN_LLVM_CONFIG llvm-config-12)
set(CMAKE_C_COMPILER ${GRIFFIN_C_COMPILER})
set(CMAKE_CXX_COMPILER ${GRIFFIN_CXX_COMPILER})
project(griffin)

# set all code as PIC
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

# with or without quote, that's a difference
set(GRIFFIN_LDFLAGS "-lodbc -lodbcinst -lpthread -ldl -lboost_serialization -lboost_regex -lboost_program_options")
set(AUTODRIVER_LDFLAGS -lodbc -lodbcinst -lpthread -ldl -lboost_serialization -lboost_regex -lboost_program_options)
set(CMAKE_EXE_LINKER_FLAGS ${GRIFFIN_LDFLAGS})
set(CMAKE_MODULE_LINKER_FLAGS ${GRIFFIN_LDFLAGS})

# don't be lazy, add source files one by one please
# you can do it with `cat **/*.{cc,cpp}<TAB>`
# libsqlsim.a
add_library(sqlsim STATIC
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
    src/utils_ini_v2.cpp 
    src/utils_metadata_version.cpp 
    src/utils_network.cpp 
    src/utils_odbc.cpp 
    src/utils_shmid.cpp 
    src/utils_string.cpp 
    src/utils_timeout.cpp
    sqlsmith_extension/dump.cc
    sqlsmith_extension/expr.cc 
    sqlsmith_extension/grammar.cc 
    sqlsmith_extension/impedance.cc
    sqlsmith_extension/log.cc
    sqlsmith_extension/prod.cc
    sqlsmith_extension/random.cc
    sqlsmith_extension/relmodel.cc
    sqlsmith_extension/schema.cc
    sqlsmith_extension/griffin_interface.cc
    sqlsmith_extension/griffin_tokens/aggregate_tokens.cc
    sqlsmith_extension/griffin_tokens/const_tokens.cc
    sqlsmith_extension/griffin_tokens/function_tokens.cc
    sqlsmith_extension/griffin_tokens/operator_tokens.cc
    sqlsmith_extension/griffin_tokens/tokens.cc
)

# build mutators
add_subdirectory(custom_mutator)

include(ExternalProject)

# build afl++ lego
add_subdirectory(aflpp_dependencies)

# build autodriver v2
add_executable(autodriver_odbc_v2 autodriver_odbc/autodriver_odbc_v2.cpp)
target_link_libraries(autodriver_odbc_v2 sqlsim ${EXTRA_LIBS})

# write map size file
set(LEGO_MAP_SIZE_DEFAULT_VALUE 263000)
file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/afl-lego.c
"#include <stdint.h>
uint32_t LEGO_custom_map_size = ${LEGO_MAP_SIZE_DEFAULT_VALUE};"
)

add_library(afl_map STATIC
    ${CMAKE_CURRENT_BINARY_DIR}/afl-lego.c
    autodriver_odbc/afl_map.cpp
)   

# build autodriver v5
add_custom_command(OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp
    DEPENDS dep_aflpp_lego
    COMMAND ${CMAKE_CURRENT_BINARY_DIR}/aflpp_dependencies/AFLplusplus-LEGO/bin/afl-clang-fast++
        -o ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp
        ${CMAKE_CURRENT_SOURCE_DIR}/autodriver_odbc/autodriver_odbc_v5_aflpp.cpp
        ${CMAKE_CURRENT_BINARY_DIR}/libafl_map.a
        ${CMAKE_CURRENT_BINARY_DIR}/libsqlsim.a
        ${AUTODRIVER_LDFLAGS}
    COMMENT "Building afl-clang-fast++ executable autodriver_odbc_v5_aflpp"
)

# make v5 to be dependable
add_custom_target(autodriver_odbc_v5_aflpp_bin
    DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/autodriver_odbc_v5_aflpp
)
# make v5 build, disguise as a dependency of v2
add_dependencies(autodriver_odbc_v2 autodriver_odbc_v5_aflpp_bin)
