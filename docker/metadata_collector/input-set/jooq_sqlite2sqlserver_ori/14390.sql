create table t1 (a other, b other);
create index t1aa on t1(a, a);
insert into t1 values (1, 2);
update sqlite_stat1 set stat = '27 3 3' where idx = 't1aa';
select a from t1 where (a = 1 or a = 2);
