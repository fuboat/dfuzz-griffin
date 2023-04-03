create table t1 (x other);
insert into t1 values (1);
insert into t1 values (2);
create table t2 (y other);
insert into t2 select (x + 2) from t1;
insert into t2 select (x + 4) from t1;
select max(x) from t1;
begin try create table t4 (q other) end try begin catch if error_number() != 2714 throw; end catch;
