select case when @@binlog_format like 'MIXED' then 1 when not (@@binlog_format like 'MIXED') then 0 end;
select @@DATADIR;
select (cast(@@DATADIR as varchar(max)) + 'binlog.000001');
