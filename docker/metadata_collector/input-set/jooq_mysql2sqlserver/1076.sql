select case when count(*) in (1, 2) then 1 when not (count(*) in (1, 2)) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (USER = 'system user' and STATE like '%committed%');
