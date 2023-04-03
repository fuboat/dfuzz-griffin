select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [User lock] and info = [SELECT GET_LOCK('Bug44521', 100)]);
select id from information_schema.processlist where (state = [User lock] and info = [SELECT GET_LOCK('Bug44521', 100)]);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where id = 132;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [User lock] and info = [SELECT * FROM v1]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [User lock] and info = [SELECT * FROM v1]);
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
