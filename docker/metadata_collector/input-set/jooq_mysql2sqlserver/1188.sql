create table t1 (id int);
insert into t1 values (1), (2);
create database [#mysql50#not_lost+found];
use [#mysql50#not_lost+found];
create table t1 (id int);
insert into t1 values (1), (2);
select * from [#mysql50#not_lost+found].t1;
select * from [#mysql50#not_lost+found].t1;
drop database [#mysql50#not_lost+found];
