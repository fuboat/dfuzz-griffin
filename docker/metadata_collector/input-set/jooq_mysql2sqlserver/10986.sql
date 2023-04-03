select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select @@global.performance_schema_max_digest_sample_age;
select case when @max_timer_wait_1 >= @max_timer_wait_2 then 1 when not (@max_timer_wait_1 >= @max_timer_wait_2) then 0 end;
select case when @query_sample_timer_wait_1 <= @query_sample_timer_wait_2 then 1 when not (@query_sample_timer_wait_1 <= @query_sample_timer_wait_2) then 0 end;
