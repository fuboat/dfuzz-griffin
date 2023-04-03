select sql_text from mysql.slow_log where query_time >= '00:00:02';
truncate table mysql.slow_log;
create table t2 (id int);
select sql_text from mysql.slow_log where query_time >= '00:00:02';
truncate table mysql.slow_log;
