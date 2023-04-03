create table t1 (x TEXT, y TEXT);
create table t2 (a TEXT, b TEXT);
create index i1 on t1(x, y);
insert into t1 values (1, 100);
insert into t1 values (2, 200);
insert into t2 select * from t1;
delete from t2;
select count(*) from t1;
