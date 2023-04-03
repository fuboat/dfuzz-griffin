create table t1 (a other, b other);
insert into t1 values ('hello', 'world');
create table t2 (x other, y other);
insert into t2 values (12345, 67890);
select * from t1, t2;
