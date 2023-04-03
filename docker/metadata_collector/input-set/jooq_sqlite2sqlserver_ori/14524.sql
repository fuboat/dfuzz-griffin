select * from sqlite_master;
create table t1 (a other, b other);
insert into t1 values (1, 2);
commit;
select * from t1;
insert into t1 values (3, 4);
