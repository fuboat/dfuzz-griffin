insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
select * from t1;
insert into t1 values ('x', 'x');
commit;
delete from t1;
select count(*) from t1;
insert into t1 values ('y', 'y');
