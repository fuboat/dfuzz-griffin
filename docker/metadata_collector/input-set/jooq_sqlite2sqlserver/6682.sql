create table t1 (a TEXT, b TEXT);
insert into t1 values ('hello', 'world');
create table t2 (x TEXT, y TEXT);
insert into t2 values (12345, 67890);
select * from t1, t2;
