create table t1 (a other);
insert into t1 values (123), (456);
select a from t1 order by a;
insert into t1 values (789);
select a from t1 order by a;
update t1 set a = (a + 1);
