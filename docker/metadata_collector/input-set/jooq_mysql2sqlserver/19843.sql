select case when @@GLOBAL.master_info_repository = 'FILE' then 1 when not (@@GLOBAL.master_info_repository = 'FILE') then 0 end;
