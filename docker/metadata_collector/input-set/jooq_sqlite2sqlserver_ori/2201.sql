save transaction sp1;
create table t1 (x other);
insert into t1 values (1);
select count(*) from sqlite_master;
select * from t1;
rollback transaction sp1;
create table t1 (x other);
insert into t1 values (1);
select * from t1;
