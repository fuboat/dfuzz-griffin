create table t1 (a TEXT, b TEXT);
insert into t1 values ('o', 't');
insert into t1 values ('t', 'f');
select * from t1;
commit;
