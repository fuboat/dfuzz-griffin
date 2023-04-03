create table t1 (a other, b other, unique (a, b));
create table t2 (a other, b other, unique (a, b));
insert into t2 select * from t1;
select * from t2 order by a, b;
delete from t1;
