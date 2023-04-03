create table t3 (a UNIQUE, b UNIQUE);
insert into t3 values ('one', 'one');
insert into t3 values ('two', 'two');
insert into t3 values ('three', 'one');
select * from t3;
