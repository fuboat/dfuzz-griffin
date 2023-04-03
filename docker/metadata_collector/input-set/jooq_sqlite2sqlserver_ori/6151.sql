create table t1 (a other, b other);
create table t2 (a other, b other);
create table t3 (a other, b other);
create table log (x other);
insert into t1 values ('+', 'o');
select * from log;
delete from log;
update t1 set b = '*';
delete from t1;
