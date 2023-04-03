select count(*) from performance_schema.processlist;
select count(*) from information_schema.processlist;
select count(*) from performance_schema.processlist pspl left outer join information_schema.processlist ispl on (pspl.host = ispl.host and pspl.id = ispl.id);
