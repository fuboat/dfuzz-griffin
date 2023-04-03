create table t1 (a other, b other);
insert into t1 values (1, 1);
insert into t1 values (2, 2);
create table t2 (x other, y other);
insert into t2 values (1, 1);
select (select count(case when x = 1 then a end) from t2) from t1;
select (select count((a + x)) from t2) from t1;
select (select count(a) from t2) from t1;
