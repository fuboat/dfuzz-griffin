select case when len(@start_value) > 0 then 1 when not (len(@start_value) > 0) then 0 end;
select case when len(@@global.general_log_file) > 0 then 1 when not (len(@@global.general_log_file) > 0) then 0 end;
