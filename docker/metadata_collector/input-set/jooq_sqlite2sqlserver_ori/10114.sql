create table t1 (a other, b other);
insert into t1 values (1, 1);
insert into t1 values (2, 2);
insert into t1 values (3, 3);
insert into t1 values (4, 4);
delete from sqlite_master where 1 <> 0;
select * from sqlite_master;
