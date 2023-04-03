create table t1 (a other, b other);
create index i1 on t1(a, b);
create trigger t1_t1 on t1 after insert as begin begin update t1 set b = ('value: ' + cast(a as varchar(max))) where t1.rowid = new.rowid; end; end;;
insert into t1 (a) values (1);
insert into t1 (a) values (2);
select * from t1;
