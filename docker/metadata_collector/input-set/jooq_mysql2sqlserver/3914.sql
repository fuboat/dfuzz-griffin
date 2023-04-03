select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from performance_schema.setup_instruments where name like [wait/io/socket/%];
select count(*) from performance_schema.socket_instances;
