create table t3 (a TEXT, b TEXT, c TEXT);
create table t4 (x TEXT, y TEXT, z TEXT);
insert into t4 values (123, 456, 789);
commit;
select * from t4;
select * from t3;
