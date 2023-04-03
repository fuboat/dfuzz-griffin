create table t1 (x int);
insert into t1 values (1);
create table t2 (y int);
insert into t2 values (2);
with t1 as (select (y + 100) x from t2) update t1 set x = (select x from t1);
select x, y from t1, t2;
