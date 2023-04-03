create table t1 (a int);
create procedure p1 as begin  declare @a time;begin set @a = '01:01:01'; insert into t1 values (case when @a = 10101 then 1 when not (@a = 10101) then 0 end); end; end;;
select * from t1;
select * from t1;
drop table t1;
drop procedure p1;
