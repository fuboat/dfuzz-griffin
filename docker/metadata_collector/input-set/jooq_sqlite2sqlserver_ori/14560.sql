create table t1 (a other, b other);
insert into t2 select * from t1;
commit;
select count(*) from t1;
