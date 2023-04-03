create table t1 (a other, b other);
insert into t1 values ('Canberra', 'ACT');
select * from t1;
insert into t1 values ('Darwin', 'NT');
commit;
insert into t1 values ('Adelaide', 'SA');
commit;
