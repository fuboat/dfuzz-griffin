create table t6 (a other, b other);
insert into t6 values (1, 2);
save transaction one;
insert into t6 values (3, 4);
rollback transaction one;
select * from t6;
rollback;
create table t6 (a other, b other);
