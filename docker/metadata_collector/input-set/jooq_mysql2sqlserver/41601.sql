select space from INFORMATION_SCHEMA.INNODB_BUFFER_PAGE where TABLE_NAME like [%infoschema_buffer_test%] group by space;
select @@innodb_buffer_pool_size;
select round((25165824 * 2.0), 0);
select round((50331648 / 1024), 0);
