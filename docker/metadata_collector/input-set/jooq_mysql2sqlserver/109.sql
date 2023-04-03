select plugin_name, plugin_type_version from information_schema.plugins where (plugin_type = 'authentication' and plugin_library is not null) order by plugin_name;
