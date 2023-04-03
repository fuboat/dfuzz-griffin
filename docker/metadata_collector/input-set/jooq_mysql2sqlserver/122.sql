select @@auto_increment_offset;
select case when @@session.auto_increment_offset = 36 then 1 when not (@@session.auto_increment_offset = 36) then 0 end;
select case when @@auto_increment_offset = -10 then 1 when not (@@auto_increment_offset = -10) then 0 end;
select @@auto_increment_offset;
