select case when @@GLOBAL.relay_log_info_repository = 'FILE' then 1 when not (@@GLOBAL.relay_log_info_repository = 'FILE') then 0 end;
