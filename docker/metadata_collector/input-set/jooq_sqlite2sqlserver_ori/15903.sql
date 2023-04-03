create table t1 (x other);
create table t2 (y other);
create trigger r5 on t1 after insert as begin begin insert into t2 values (0); insert into t2 values (1); insert into t2 values (2); insert into t2 values (3); insert into t2 values (4); end; end;;
insert into t1 values (5);
select count(*) from t2;
