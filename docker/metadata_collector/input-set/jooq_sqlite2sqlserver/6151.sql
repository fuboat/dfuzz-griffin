create table t1 (a TEXT, b TEXT);
create table t2 (a TEXT, b TEXT);
create table t3 (a TEXT, b TEXT);
create table log (x TEXT);
insert into t1 values ('+', 'o');
select * from log;
delete from log;
update t1 set b = '*';
delete from t1;
