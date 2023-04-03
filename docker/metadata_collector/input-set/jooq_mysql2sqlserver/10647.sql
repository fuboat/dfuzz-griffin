select @err_log;
select case when charindex([.], @err_log) = 1 then 1 when not (charindex([.], @err_log) = 1) then 0 end;
select @@datadir;
