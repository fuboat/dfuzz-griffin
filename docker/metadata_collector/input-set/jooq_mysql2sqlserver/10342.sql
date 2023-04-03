select case when @@server_id <> 0 then 1 when not (@@server_id <> 0) then 0 end;
select case when 'No such row' = 'No such row' then 1 when not ('No such row' = 'No such row') then 0 end;
select (('/root/fast_dir/usr/local/mysql/mysql-test/var/file_list_' + cast(@@server_id as varchar(max))) + '.flist');
select @@global.secure_file_priv;
select case when (@@global.innodb_force_recovery = 0 and '/root/fast_dir/usr/local/mysql/mysql-test/var/' = '/root/fast_dir/usr/local/mysql/mysql-test/var/') then 1 when not (@@global.innodb_force_recovery = 0 and '/root/fast_dir/usr/local/mysql/mysql-test/var/' = '/root/fast_dir/usr/local/mysql/mysql-test/var/') then 0 end;
select case when 'No such row' <> '' then 1 when not ('No such row' <> '') then 0 end;
