select @@global.div_precision_increment;
select @@session.div_precision_increment;
select case when @@session.div_precision_increment = 2 then 1 when not (@@session.div_precision_increment = 2) then 0 end;
