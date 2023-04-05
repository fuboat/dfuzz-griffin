function(add_custom_mutator mutator_name)
    add_library(${mutator_name} MODULE ${mutator_name}.cpp)
    target_link_libraries(${mutator_name} sqlsim ${EXTRA_LIBS})
endfunction()

add_custom_mutator(merge_odbc_ver_dynamic)
add_custom_mutator(print_shmid)
add_custom_mutator(wait_for_shmid)
add_custom_mutator(firebird_plugin)