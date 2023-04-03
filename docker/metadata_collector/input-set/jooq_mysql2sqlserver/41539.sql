select case when @@session.default_storage_engine = 'innodb' then 1 when not (@@session.default_storage_engine = 'innodb') then 0 end;
