select case when ('--plugin-dir=' + replace(@@plugin_dir, '\\', '/')) <> '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin/' then 1 when not (('--plugin-dir=' + replace(@@plugin_dir, '\\', '/')) <> '--plugin-dir=/root/fast_dir/usr/local/mysql/lib/plugin/') then 0 end;
select @@datadir;
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
