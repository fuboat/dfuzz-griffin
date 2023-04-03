select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where INFO = [UPDATE bug51920 SET i=2];
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where ID = @thread_id;
