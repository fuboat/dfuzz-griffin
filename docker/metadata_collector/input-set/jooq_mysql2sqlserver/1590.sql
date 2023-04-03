select PAGE_NUMBER from information_schema.innodb_buffer_page_lru where table_name = '`test`.`ib_bp_test`';
select count(*) from information_schema.innodb_buffer_page_lru where table_name = '`test`.`ib_bp_test`';
