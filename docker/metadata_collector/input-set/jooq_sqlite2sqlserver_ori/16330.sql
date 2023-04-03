create table t3 (a other, b other, c other);
create table t4 (x other, y other, z other);
insert into t4 values (123, 456, 789);
commit;
select * from t4;
select * from t3;
