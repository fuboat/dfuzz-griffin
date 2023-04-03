select case when @@session.timestamp <> 1100000000 then 1 when not (@@session.timestamp <> 1100000000) then 0 end;
select case when @@session.timestamp <> 1000000000 then 1 when not (@@session.timestamp <> 1000000000) then 0 end;
select case when @@session.timestamp = 1100000000 then 1 when not (@@session.timestamp = 1100000000) then 0 end;
