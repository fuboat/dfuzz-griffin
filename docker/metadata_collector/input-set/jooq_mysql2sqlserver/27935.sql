select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;
select len('1');
select replicate(' ', 1);
select ' ';
select @@GLOBAL.GTID_MODE;
select @@GLOBAL.BINLOG_FORMAT;
select newid();
