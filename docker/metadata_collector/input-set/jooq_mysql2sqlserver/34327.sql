select count(*) from INFORMATION_SCHEMA.PLUGINS where (PLUGIN_NAME = 'test_plugin_server' and PLUGIN_LIBRARY like 'auth_test_plugin%');
