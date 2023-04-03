select case when (@@binlog_format like 'MIXED' or @@binlog_format like 'ROW') then 1 when not (@@binlog_format like 'MIXED' or @@binlog_format like 'ROW') then 0 end;
select @@datadir;
select case when @@GLOBAL.binlog_format = 'STATEMENT' then 1 when not (@@GLOBAL.binlog_format = 'STATEMENT') then 0 end;
select case when @@GLOBAL.binlog_format = 'STATEMENT' then 1 when not (@@GLOBAL.binlog_format = 'STATEMENT') then 0 end;
select @@datadir;
