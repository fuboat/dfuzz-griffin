select case when @@global.read_only = 1 then 1 when not (@@global.read_only = 1) then 0 end;
