select case when count(*) = 3 then 1 when not (count(*) = 3) then 0 end from information_schema.columns where table_name = 't1';
select case when count(*) = 5 then 1 when not (count(*) = 5) then 0 end from information_schema.columns where table_name = 't1';
select case when count(*) = 5 then 1 when not (count(*) = 5) then 0 end from information_schema.columns where table_name = 't1';
