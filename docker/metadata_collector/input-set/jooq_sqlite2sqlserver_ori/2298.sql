create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
select * from t1;
create table t2 (a UNIQUE, b UNIQUE);
select count(*) from t2;
