select count(*) from INFORMATION_SCHEMA.PLUGINS where (PLUGIN_NAME = 'qa_auth_server' and PLUGIN_LIBRARY like 'qa_auth_server%');
