select count(*) from INFORMATION_SCHEMA.PLUGINS where (PLUGIN_NAME = 'qa_auth_server' and PLUGIN_LIBRARY like 'qa_auth_server%');
select trim(trailing '/debug' from '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin');
