select @@datadir;
select @@datadir;
select case when @a like [%@@session.sql_mode=0%] then 1 when not (@a like [%@@session.sql_mode=0%]) then 0 end;
select @@datadir;
