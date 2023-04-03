begin transaction;
select count(*) from information_schema.processlist where command <> 'Daemon';
rollback;
select count(*) from information_schema.processlist where command <> 'Daemon';
