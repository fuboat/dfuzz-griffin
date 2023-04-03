select case when @@global.innodb_redo_log_encrypt = 0 then 1 when not (@@global.innodb_redo_log_encrypt = 0) then 0 end;
