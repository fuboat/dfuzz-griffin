select case when (support = 'YES' or support = 'DEFAULT') then 1 when not (support = 'YES' or support = 'DEFAULT') then 0 end from information_schema.engines where engine = 'archive';
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
