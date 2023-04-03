select password_last_changed from mysql.user where (Host = 'localhost' and User = 'mysql.sys');
select Timestamp from mysql.tables_priv where (Host = 'localhost' and Db = 'sys' and User = 'mysql.sys' and Table_name = 'sys_config');
