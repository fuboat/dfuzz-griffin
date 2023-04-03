select @@global.collation_connection;
select @@session.collation_connection;
select @@collation_connection, @@character_set_database;
select case when 'mysql' = 'MySql' then 1 when not ('mysql' = 'MySql') then 0 end;
select case when 'mysql' = 'MySql' then 1 when not ('mysql' = 'MySql') then 0 end;
