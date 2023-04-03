select case when @@global.max_execution_time = 1844674407370955615 then 1 when not (@@global.max_execution_time = 1844674407370955615) then 0 end;
select case when @@session.max_execution_time = 1844674407370955615 then 1 when not (@@session.max_execution_time = 1844674407370955615) then 0 end;
