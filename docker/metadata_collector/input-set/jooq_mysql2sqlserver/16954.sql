select @@datadir;
select id from information_schema.processlist where (processlist.command like '%Binlog%' and state like '%Source has sent%');
select id from information_schema.processlist where (processlist.command like '%Binlog%' and state like '%Source has sent%');
