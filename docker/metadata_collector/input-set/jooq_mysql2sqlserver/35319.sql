select (5 * 10);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where INFO = [KILL QUERY 21];
