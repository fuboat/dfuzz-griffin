select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end;
