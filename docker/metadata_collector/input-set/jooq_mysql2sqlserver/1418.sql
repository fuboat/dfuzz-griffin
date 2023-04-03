select case when @start_global_value = @start_session_value then 1 when not (@start_global_value = @start_session_value) then 0 end;
