select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User lock');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User sleep');
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where id = 36;
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User lock');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User lock');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User lock');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'SET @aux%' and state = 'User lock');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User lock');
