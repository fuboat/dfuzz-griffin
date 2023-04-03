select case when plugin_library is null then 1 else 0 end from information_schema.plugins where plugin_name like '%federated%';
