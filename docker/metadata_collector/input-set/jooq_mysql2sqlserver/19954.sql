select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where id in ('16', '17');
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
