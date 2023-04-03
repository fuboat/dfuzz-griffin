select @@global.log_output;
truncate table mysql.general_log;
select 'abc';
select count(*) from mysql.general_log;
truncate table mysql.general_log;
select 'abc';
truncate table mysql.general_log;
select 'abc';
select count(*) from mysql.general_log;
