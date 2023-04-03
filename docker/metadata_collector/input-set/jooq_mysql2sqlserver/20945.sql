select @@global.slow_query_log_file;
select count(processlist_info) from performance_schema.threads where processlist_state = [User sleep];
select count(processlist_info) from performance_schema.threads where processlist_state = [User sleep];
select @@global.slow_query_log_file;
