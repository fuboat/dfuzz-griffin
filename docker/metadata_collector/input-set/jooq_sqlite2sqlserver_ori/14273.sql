create table a (a other, b other, c other);
insert into a values (1, 2, 3);
insert into a values (4, 5, 6);
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (x int not null, primary key (x));
insert into t1 values (123);
insert into t1 values (99);
select case when exists (select top 9223372036854775807 count(*) over () from t1 order by sum(x) over ()) then 1 else 0 end;
