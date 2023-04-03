select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.threads where (processlist_info like [SELECT regexp_instr%] and processlist_state = [executing]);
