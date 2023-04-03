select @@global.default_storage_engine;
select case when (((@sleep_time_per_result_row * @row_count) - @max_acceptable_delay) > @sleep_time_per_result_row and (@row_count - 1) >= 3) then 1 when not (((@sleep_time_per_result_row * @row_count) - @max_acceptable_delay) > @sleep_time_per_result_row and (@row_count - 1) >= 3) then 0 end;
select @row_count;
select case when @aux1 <> 1 then 1 when not (@aux1 <> 1) then 0 end;
