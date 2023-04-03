select count(*) from INFORMATION_SCHEMA.PLUGINS where (PLUGIN_NAME = 'qa_auth_interface' and PLUGIN_LIBRARY like 'qa_auth_interface%');
select trim(trailing '/debug' from '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin');
select @@global.partial_revokes;
