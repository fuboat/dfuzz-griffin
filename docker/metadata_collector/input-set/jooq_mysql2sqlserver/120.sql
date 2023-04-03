select case when @@session.auto_increment_increment = 10 then 1 when not (@@session.auto_increment_increment = 10) then 0 end;
select @@global.auto_increment_increment;
select @@session.auto_increment_increment;
select case when @@session.auto_increment_increment = 20 then 1 when not (@@session.auto_increment_increment = 20) then 0 end;
select @@auto_increment_increment;
select @@global.auto_increment_increment;
