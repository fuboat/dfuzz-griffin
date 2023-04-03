select case when @@binlog_format like 'ROW' then 1 when not (@@binlog_format like 'ROW') then 0 end;
select @@datadir;
select @@datadir;
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
