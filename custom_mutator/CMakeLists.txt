include(ExternalProject)

set(JEMALLOC_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/extra/jemalloc)
set(JEMALLOC_BINARY_DIR ${CMAKE_BINARY_DIR}/jemalloc_build)
set(JEMALLOC_LIBRARY ${JEMALLOC_BINARY_DIR}/lib/libjemalloc.so)

ExternalProject_Add(
    jemalloc_external
    SOURCE_DIR ${JEMALLOC_SOURCE_DIR}
    CONFIGURE_COMMAND /bin/sh -c "[ -x \"${JEMALLOC_SOURCE_DIR}/configure\" ] || (cd \"${JEMALLOC_SOURCE_DIR}\" && ./autogen.sh > /dev/null) && \"${JEMALLOC_SOURCE_DIR}/configure\" --disable-initial-exec-tls > /dev/null"
    BUILD_COMMAND make -j20
    INSTALL_COMMAND ""
    BINARY_DIR ${JEMALLOC_BINARY_DIR}
    INSTALL_DIR ${CMAKE_BINARY_DIR}/jemalloc_install
    BUILD_BYPRODUCTS ${JEMALLOC_LIBRARY}
)

add_library(jemalloc_custom SHARED IMPORTED)
add_dependencies(jemalloc_custom jemalloc_external)
set_property(TARGET jemalloc_custom PROPERTY IMPORTED_LOCATION ${JEMALLOC_LIBRARY})

add_subdirectory(reset_plugins)
add_subdirectory(squirrel_dependencies)
add_subdirectory(trimmer)

function(add_custom_mutator mutator_name)
    add_library(${mutator_name} MODULE ${mutator_name}.cpp)
    target_link_libraries(${mutator_name} sqlsim ${EXTRA_LIBS})
endfunction()

add_custom_mutator(merge_odbc_ver_dynamic)
add_custom_mutator(print_shmid)
add_custom_mutator(sqlsim_trimmer)
add_custom_mutator(wait_for_shmid)
add_custom_mutator(single_select_converter)
add_custom_mutator(single_select_projection_trimmer)

function(add_plugin plugin_name)
    add_library(${plugin_name} MODULE ${plugin_name}.cpp)
endfunction()

add_plugin(firebird_plugin)
