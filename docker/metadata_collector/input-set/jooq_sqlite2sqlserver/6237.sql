create table t1 (a TEXT);
insert into t1 (a) values (5);
create view t2 as select a from t1 union all select a from t1;
create table t3 (b TEXT, c TEXT);
insert into t3 (b, c) values (1, 2);
select * from t3;
