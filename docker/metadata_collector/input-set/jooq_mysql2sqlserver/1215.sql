select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from INFORMATION_SCHEMA.STATISTICS where TABLE_NAME = 't1';
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from INFORMATION_SCHEMA.STATISTICS where TABLE_NAME = 't1';
