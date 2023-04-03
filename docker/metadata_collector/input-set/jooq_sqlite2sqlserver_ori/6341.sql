select case when 1 = 0 then 1 when not (1 = 0) then 0 end;
select case when not (1 = 0) then 1 when not (not (1 = 0)) then 0 end;
