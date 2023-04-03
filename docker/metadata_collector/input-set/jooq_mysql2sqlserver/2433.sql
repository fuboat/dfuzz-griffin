select @@global.max_seeks_for_key;
select @@session.max_seeks_for_key;
select case when @@session.max_seeks_for_key = 10 then 1 when not (@@session.max_seeks_for_key = 10) then 0 end;
select @@global.max_seeks_for_key;
select @@session.max_seeks_for_key;
