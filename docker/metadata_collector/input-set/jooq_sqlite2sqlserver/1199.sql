create table t1 (x TEXT);
insert into t1 values ('one');
insert into t1 values ('two');
insert into t1 values ('three');
insert into t1 values ('four');
commit;
select * from t1;
