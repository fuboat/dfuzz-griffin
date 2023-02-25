function(add_extension extension_name)
    add_executable(${extension_name} ${extension_name}.cpp)
    target_link_libraries(${extension_name} sqlsim ${EXTRA_LIBS})
endfunction()

add_extension(test_persistent_storage)
add_extension(custom_mutator_tester)
add_extension(poc_trimmer)
add_extension(controller_on_shm)

