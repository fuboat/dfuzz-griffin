select case when @@have_dynamic_loading <> 'YES' then 1 when not (@@have_dynamic_loading <> 'YES') then 0 end;
select case when ('--plugin-dir=' + replace(@@plugin_dir, '\\', '/')) <> '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin/' then 1 when not (('--plugin-dir=' + replace(@@plugin_dir, '\\', '/')) <> '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin/') then 0 end;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (state = [Waiting for table metadata lock] and id = 13);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (state = [Waiting for table metadata lock] and id = 13);
