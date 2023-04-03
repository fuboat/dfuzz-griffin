create table t1 (a int not null, b UNIQUE, c other, primary key (a));
insert into t1 values (1, 1, 'one');
insert into t1 values (2, 2, 'two');
