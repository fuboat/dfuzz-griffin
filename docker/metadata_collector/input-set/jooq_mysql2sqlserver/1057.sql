select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from mysql.general_log;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text = 'SELECT 1 = 1 FROM t1';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text = 'SELECT 2 = 2 FROM t1';
truncate table mysql.slow_log;
truncate table mysql.general_log;
