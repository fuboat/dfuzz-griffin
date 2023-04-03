select ('/root/fast_dir/usr/local/mysql/mysql-test/var/tmp/_ag_' + cast(newid() as varchar(max)));
select case when 'server_0' = 'default' then 1 when not ('server_0' = 'default') then 0 end;
