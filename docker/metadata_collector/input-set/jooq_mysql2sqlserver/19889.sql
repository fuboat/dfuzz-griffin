select sql_text from mysql.slow_log where sql_text like [%SET PASSWORD FOR `test_user4`@`localhost`%];
select [slow -->], sql_text from mysql.slow_log where sql_text like [%USER 'u16467055'%];
