create table t1 (a int not null, b other, primary key (a));
insert into t1 values (-1, 'abcdefghij');
insert into t1 values (0, 'abcdefghij');
select rootpage from sqlite_master;
