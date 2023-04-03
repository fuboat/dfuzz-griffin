create table t1 (a TEXT, b TEXT);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
select * from t1;
commit;
insert into t1 values (5, 6);
