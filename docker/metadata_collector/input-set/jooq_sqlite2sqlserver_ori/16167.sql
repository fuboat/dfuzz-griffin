create table t1 (a other);
insert into t1 values (1);
alter table t1 add b text default -123.0;
alter table t1 add c text default -123.5;
alter table t1 add d text default -('hello');
