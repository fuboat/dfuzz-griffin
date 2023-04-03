create table t1 (a text) engine INNODB row_format dynamic;
insert into t1 (a) values ((('A' + space(8000)) + 'B'));
insert into t1 select a from t1;
update t1 set a = ((cast(a as varchar(max)) + cast(rand() as varchar(max))) + cast(a as varchar(max)));
update t1 set a = ((cast(a as varchar(max)) + cast(rand() as varchar(max))) + cast(a as varchar(max)));
