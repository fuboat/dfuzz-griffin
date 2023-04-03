select case when @@session.default_storage_engine = 'myisam' then 1 when not (@@session.default_storage_engine = 'myisam') then 0 end;
select case when @@session.default_storage_engine = 'innodb' then 1 when not (@@session.default_storage_engine = 'innodb') then 0 end;
select case when @@session.default_storage_engine = 'innodb' then 1 when not (@@session.default_storage_engine = 'innodb') then 0 end;
select case when @@session.default_storage_engine = 'MyISAM' then 1 when not (@@session.default_storage_engine = 'MyISAM') then 0 end;
