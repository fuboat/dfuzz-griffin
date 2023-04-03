select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text like 'SELECT 1';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text like 'SELECT 1, sleep(3)';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text like 'SELECT 2';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text like 'SELECT 2, sleep(3)';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text like 'SELECT 3';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from mysql.slow_log where sql_text like 'SELECT 3, sleep(3)';
