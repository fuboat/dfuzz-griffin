function(add_plugin plugin_name)
    add_library(${plugin_name} MODULE ${plugin_name}.cpp)
endfunction()

add_plugin(virtuoso_plugin)
add_plugin(duckdb_plugin)
add_plugin(sqlite_plugin)

target_link_libraries(sqlite_plugin sqlsim ${EXTRA_LIBS})
