select @@port;
select case when count(*) <> 2 then 1 when not (count(*) <> 2) then 0 end from information_schema.innodb_tablespaces where space_type = 'Undo';
