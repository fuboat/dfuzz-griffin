select count(@@GLOBAL.innodb_max_undo_log_size);
select floor((@@GLOBAL.innodb_max_undo_log_size / @@GLOBAL.innodb_page_size));
