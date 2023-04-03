create table t1 (a int not null, b other, primary key (a));
insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
create table t2 (x other);
select name, rootpage from sqlite_master;
