select case when charindex([.err], @err_log) > 0 then 1 when not (charindex([.err], @err_log) > 0) then 0 end;
