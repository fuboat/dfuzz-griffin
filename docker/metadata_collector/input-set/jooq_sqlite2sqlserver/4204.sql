create table t1 (a int not null, b TEXT, primary key (a));
insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
create table t3 (x TEXT);
drop table t3;
select name, rootpage from sqlite_master;
