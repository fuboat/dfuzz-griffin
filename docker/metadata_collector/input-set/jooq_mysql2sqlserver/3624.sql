create table t1 (a int);
insert into t1 values (1);
create view v1 as select a from t1;
insert into v1 values (2);
select * from v1 order by a;
begin try drop view v1 end try begin catch if error_number() != 3701 throw; end catch;
drop table t1;
