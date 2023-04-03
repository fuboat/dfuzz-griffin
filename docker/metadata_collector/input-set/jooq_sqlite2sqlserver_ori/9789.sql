create table t1 (a other, b other);
create index t1b on t1(b);
create table t2 (x other, y UNIQUE);
insert into t2 values (3, 4);
insert into t1 (a, b) values (1, 2);
select 'A', * from t2 where y = 4;
select 'B', * from t1;
commit;
select 'C', * from t1;
