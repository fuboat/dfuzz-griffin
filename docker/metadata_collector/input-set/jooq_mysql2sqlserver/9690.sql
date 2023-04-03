select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (info like [%insert into t2 values%] and state like 'User lock');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where state = 'User lock';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where state = 'User lock';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where state = 'User lock';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where state = 'User lock';
