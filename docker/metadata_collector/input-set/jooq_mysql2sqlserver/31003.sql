select case when @@server_id <> 0 then 1 when not (@@server_id <> 0) then 0 end;
select case when 'No such row' = 'No such row' then 1 when not ('No such row' = 'No such row') then 0 end;
select (('/root/fast_dir/usr/local/mysql/mysql-test/var/file_list_' + cast(@@server_id as varchar(max))) + '.flist');
select @@global.secure_file_priv;
select case when (@@global.innodb_force_recovery = 0 and '/root/fast_dir/usr/local/mysql/mysql-test/var/' = '/root/fast_dir/usr/local/mysql/mysql-test/var/') then 1 when not (@@global.innodb_force_recovery = 0 and '/root/fast_dir/usr/local/mysql/mysql-test/var/' = '/root/fast_dir/usr/local/mysql/mysql-test/var/') then 0 end;
select case when 'No such row' <> '' then 1 when not ('No such row' <> '') then 0 end;
select case when charindex('semijoin', @@optimizer_switch) > 0 then 1 when not (charindex('semijoin', @@optimizer_switch) > 0) then 0 end;
select case when charindex('materialization', @@optimizer_switch) > 0 then 1 when not (charindex('materialization', @@optimizer_switch) > 0) then 0 end;
select case when charindex('index_condition_pushdown', @@optimizer_switch) > 0 then 1 when not (charindex('index_condition_pushdown', @@optimizer_switch) > 0) then 0 end;
