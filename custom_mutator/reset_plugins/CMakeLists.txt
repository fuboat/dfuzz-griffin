function(add_plugin plugin_name)
    add_library(${plugin_name} MODULE ${plugin_name}.cpp)
endfunction()

add_plugin(virtuoso_plugin)
