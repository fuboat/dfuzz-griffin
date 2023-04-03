select count(*) from INFORMATION_SCHEMA.PLUGINS where (PLUGIN_NAME = 'test_plugin_server' and PLUGIN_LIBRARY like 'auth_test_plugin%');
select trim(trailing '/debug' from '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin');
