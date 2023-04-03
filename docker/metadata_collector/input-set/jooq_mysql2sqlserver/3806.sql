create schema mysqlsupertest;
truncate table performance_schema.socket_summary_by_event_name;
insert into mysqltest.my_aux (col1, col2) values (0, replicate('a', 0));
insert into mysqltest.my_aux (col1, col2) values (1, replicate('a', 0));
insert into mysqltest.my_aux (col1, col2) values (2, replicate('a', 1));
insert into mysqltest.my_aux (col1, col2) values (3, replicate('a', 1024));
select EVENT_NAME, OBJECT_INSTANCE_BEGIN, COUNT_READ, SUM_NUMBER_OF_BYTES_READ, COUNT_WRITE, SUM_NUMBER_OF_BYTES_WRITE, COUNT_MISC, statement from mysqltest.socket_summary_by_instance_detail where (EVENT_NAME like '%client_connection%' and OBJECT_INSTANCE_BEGIN <> @default_object_instance_begin) order by statement, run;
drop schema mysqltest;
drop schema mysqlsupertest;
