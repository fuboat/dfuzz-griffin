create table t1 (a int, b int);
insert into t1 values (10, 10);
create unique index t1b on t1(b) where a > null;
select * from t1 where a is not null;
