select @@session.sql_mode;
select @@session.auto_increment_increment;
select @@session.auto_increment_offset;
select case when @my_errno = 0 then 1 when not (@my_errno = 0) then 0 end;
select case when @my_errno not in (0, 1075) then 1 when not (@my_errno not in (0, 1075)) then 0 end;
select @@session.sql_mode;
select @@datadir;
