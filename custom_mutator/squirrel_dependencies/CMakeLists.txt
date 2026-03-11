set(SQLITE ON)
set(MYSQL ON)
set(POSTGRESQL ON)
# This repo vendors the Squirrel tree together with the required
# `squirrel/AFLplusplus` and `squirrel/third_party/abseil-cpp` contents.
# For Griffin builds and local mutator analysis, use that vendored tree as-is;
# do not recursively initialize nested submodules under those dependencies.
file(COPY ${CMAKE_CURRENT_SOURCE_DIR}/squirrel_original/squirrel
    DESTINATION ${CMAKE_CURRENT_BINARY_DIR}/squirrel_original/squirrel/)
add_subdirectory(./squirrel_original/squirrel)

set(OFFICIAL_SQUIRREL_JEMALLOC_OVERRIDE
    ${CMAKE_CURRENT_SOURCE_DIR}/jemalloc_override.cc)

function(enable_official_squirrel_jemalloc target_name)
    if(TARGET ${target_name})
        target_sources(${target_name} PRIVATE ${OFFICIAL_SQUIRREL_JEMALLOC_OVERRIDE})
        target_link_libraries(${target_name} jemalloc_custom)
    endif()
endfunction()

enable_official_squirrel_jemalloc(mysql_mutator)
enable_official_squirrel_jemalloc(postgresql_mutator)
enable_official_squirrel_jemalloc(sqlite_mutator)

unset(SQLITE)
unset(MYSQL)
unset(POSTGRESQL)

function(add_squirrel_implementation dbms)
    set(POSSIBLE_CPP_FILES 
    "${dbms}/include/mutator.h"
    "${dbms}/include/mutate.h"
    "${dbms}/include/ast.h"
    "${dbms}/include/utils.h"
    "${dbms}/include/define.h"
    "${dbms}/src/mutate.cpp"
    "${dbms}/src/mutator.cpp"
    "${dbms}/custom_mutator/mutator_utils.cpp"
    "${dbms}/src/ast.cpp"
    "${dbms}/src/utils.cpp"
    "${dbms}/srcs/mutator.cpp"
    "${dbms}/srcs/ast.cpp"
    "${dbms}/srcs/utils.cpp"
    "${dbms}/parser/bison_parser.cpp"
    "${dbms}/parser/flex_lexer.cpp")

    set(CPP_FILES "")
    foreach(source ${POSSIBLE_CPP_FILES})
        if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/${source})
            list(APPEND CPP_FILES ${source})
        endif()
    endforeach()
    message(STATUS "cpp files of ${dbms}: ${CPP_FILES}")

    add_library(squirrel_${dbms} MODULE ${CPP_FILES} custom_mutator/squirrel.cpp adaptor/adaptor.cpp)
    # set_target_properties(squirrel_${dbms} PROPERTIES CMAKE_CXX_COMPILER "g++")
    set_target_properties(squirrel_${dbms} PROPERTIES LINK_FLAGS "-Wl,--as-needed")
    # target_compile_options(squirrel_${dbms} PRIVATE -std=c++2a -g)
    # target_link_options(squirrel_${dbms} PRIVATE -ldl -lstdc++ -lgcc_s)
    target_compile_options(squirrel_${dbms} PRIVATE -std=c++2a -g -pg) 
    target_link_options(squirrel_${dbms} PRIVATE -ldl -lstdc++ -lgcc_s -pg -Wl,--no-as-needed)
    target_link_libraries(squirrel_${dbms} jemalloc_custom)
    string(TOUPPER "${dbms}" dbms_UPPER)
    target_compile_definitions(squirrel_${dbms} PRIVATE SQUIRREL_${dbms_UPPER})

    add_library(squirrel_${dbms}_shared SHARED ${CPP_FILES} custom_mutator/squirrel.cpp adaptor/adaptor.cpp)
    # set_target_properties(squirrel_${dbms}_shared PROPERTIES CMAKE_CXX_COMPILER "g++")
    set_target_properties(squirrel_${dbms}_shared PROPERTIES LINK_FLAGS "-Wl,--as-needed")
    # target_compile_options(squirrel_${dbms}_shared PRIVATE -std=c++2a  -g)
    # target_link_options(squirrel_${dbms}_shared PRIVATE -ldl -lstdc++ -lgcc_s)
    target_compile_options(squirrel_${dbms}_shared PRIVATE -std=c++2a -g -pg)
    target_link_options(squirrel_${dbms}_shared PRIVATE -ldl -lstdc++ -lgcc_s -pg -Wl,--no-as-needed)
    target_link_libraries(squirrel_${dbms}_shared jemalloc_custom)
    string(TOUPPER "${dbms}" dbms_UPPER)
    target_compile_definitions(squirrel_${dbms}_shared PRIVATE SQUIRREL_${dbms_UPPER})

endfunction()

if (DEFINED SQUIRREL_POSTGRES)
    add_squirrel_implementation(postgres)
elseif (DEFINED SQUIRREL_MYSQL)
    add_squirrel_implementation(mysql)
elseif (DEFINED SQUIRREL_SQLITE)
    add_squirrel_implementation(sqlite)
else()
    add_squirrel_implementation(postgres)
    add_squirrel_implementation(mysql)
    add_squirrel_implementation(sqlite)
endif()

# function(add_lego_implementation dbms)
#     set(POSSIBLE_CPP_FILES 
#     "${dbms}/include/mutator.h"
#     "${dbms}/include/mutate.h"
#     "${dbms}/include/ast.h"
#     "${dbms}/include/utils.h"
#     "${dbms}/include/define.h"
#     "${dbms}/src/mutate.cpp"
#     "${dbms}/src/mutator.cpp"
#     "${dbms}/custom_mutator/mutator_utils.cpp"
#     "${dbms}/src/ast.cpp"
#     "${dbms}/src/utils.cpp"
#     "${dbms}/parser/bison_parser.cpp"
#     "${dbms}/parser/flex_lexer.cpp")

#     set(CPP_FILES "")
#     foreach(source ${POSSIBLE_CPP_FILES})
#         if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/${source})
#             list(APPEND CPP_FILES ${source})
#         endif()
#     endforeach()
#     message(STATUS "cpp files of ${dbms}: ${CPP_FILES}")

#     add_library(lego_${dbms} MODULE ${CPP_FILES} custom_mutator/lego.cpp adaptor/adaptor.cpp)
#     set_target_properties(lego_${dbms} PROPERTIES LINK_FLAGS "-Wl,--as-needed")
#     target_compile_options(lego_${dbms} PRIVATE -std=c++2a -g)
#     target_link_options(lego_${dbms} PRIVATE -ldl -lstdc++ -lgcc_s)
#     string(TOUPPER "${dbms}" dbms_UPPER)
#     target_compile_definitions(lego_${dbms} PRIVATE SQUIRREL_${dbms_UPPER})

#     add_library(lego_${dbms}_shared SHARED ${CPP_FILES} custom_mutator/lego.cpp)
#     set_target_properties(lego_${dbms}_shared PROPERTIES LINK_FLAGS "-Wl,--as-needed")
#     target_compile_options(lego_${dbms}_shared PRIVATE -std=c++2a -g)
#     target_link_options(lego_${dbms}_shared PRIVATE -ldl -lstdc++ -lgcc_s)
#     string(TOUPPER "${dbms}" dbms_UPPER)
#     target_compile_definitions(lego_${dbms}_shared PRIVATE SQUIRREL_${dbms_UPPER})

# endfunction()

# add_lego_implementation(sqlite)
# add_lego_implementation(postgres)
# add_lego_implementation(mysql)

function(add_lego_tester_binary dbms)
set(POSSIBLE_CPP_FILES 
"${dbms}/include/mutator.h"
"${dbms}/include/mutate.h"
"${dbms}/include/ast.h"
"${dbms}/include/utils.h"
"${dbms}/include/define.h"
"${dbms}/src/mutate.cpp"
"${dbms}/src/mutator.cpp"
"${dbms}/custom_mutator/mutator_utils.cpp"
"${dbms}/src/ast.cpp"
"${dbms}/src/utils.cpp"
"${dbms}/srcs/mutator.cpp"
"${dbms}/srcs/ast.cpp"
"${dbms}/srcs/utils.cpp"
"${dbms}/parser/bison_parser.cpp"
"${dbms}/parser/flex_lexer.cpp")

set(CPP_FILES "")
foreach(source ${POSSIBLE_CPP_FILES})
    if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/${source})
        list(APPEND CPP_FILES ${source})
    endif()
endforeach()
message(STATUS "cpp files of ${dbms}: ${CPP_FILES}")

    # file(GLOB CPP_FILES "${dbms}/src/{mutate,mutator,ast,utils}.cpp" "${dbms}/parser/{bison_parser,flex_lexer}.cpp")
    add_executable(tester_${dbms} ${CPP_FILES} tester/test.cpp tester/trimmer.cpp tester/trimmer_bruteforce.cpp custom_mutator/squirrel.cpp adaptor/adaptor.cpp)
    # set_target_properties(tester_${dbms} PROPERTIES CMAKE_CXX_COMPILER "g++")
    target_compile_options(tester_${dbms} PRIVATE -std=c++2a -g)
    # target_link_libraries(tester_${dbms} squirrel_${dbms}_shared)
    target_link_libraries(tester_${dbms} sqlsim ${EXTRA_LIBS} jemalloc_custom)
    # target_link_options(tester_${dbms} PRIVATE -pg)
    string(TOUPPER "${dbms}" dbms_UPPER)
    target_compile_definitions(tester_${dbms} PRIVATE SQUIRREL_${dbms_UPPER})
endfunction()

if (DEFINED SQUIRREL_POSTGRES)
    add_lego_tester_binary(postgres)
elseif (DEFINED SQUIRREL_MYSQL)
    add_lego_tester_binary(mysql)
elseif (DEFINED SQUIRREL_SQLITE)
    add_lego_tester_binary(sqlite)
else()
    add_lego_tester_binary(postgres)
    add_lego_tester_binary(mysql)
    add_lego_tester_binary(sqlite)
endif()
