select case when charindex([mysqld.1.err], @err_log) > 0 then 1 when not (charindex([mysqld.1.err], @err_log) > 0) then 0 end;
