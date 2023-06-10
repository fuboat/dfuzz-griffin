add_subdirectory(reset_plugins)
add_subdirectory(squirrel_dependencies)

function(add_custom_mutator mutator_name)
    add_library(${mutator_name} MODULE ${mutator_name}.cpp)
    target_link_libraries(${mutator_name} sqlsim ${EXTRA_LIBS})
endfunction()

add_custom_mutator(merge_odbc_ver_dynamic)
add_custom_mutator(print_shmid)
add_custom_mutator(wait_for_shmid)

function(add_plugin plugin_name)
    add_library(${plugin_name} MODULE ${plugin_name}.cpp)
endfunction()

add_plugin(firebird_plugin)
