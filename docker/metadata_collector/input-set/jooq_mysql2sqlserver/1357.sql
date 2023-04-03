select @@general_log;
select @@general_log;
select case when @orig_file > @copy_file then 1 when not (@orig_file > @copy_file) then 0 end, case when left(@orig_file, len(@copy_file)) = @copy_file then 1 when not (left(@orig_file, len(@copy_file)) = @copy_file) then 0 end;
