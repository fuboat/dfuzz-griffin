select case when @@have_dynamic_loading <> 'YES' then 1 when not (@@have_dynamic_loading <> 'YES') then 0 end;
select case when ('--plugin-dir=' + replace(@@plugin_dir, '\\', '/')) <> '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin/' then 1 when not (('--plugin-dir=' + replace(@@plugin_dir, '\\', '/')) <> '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin/') then 0 end;
select @@lc_messages_dir;
