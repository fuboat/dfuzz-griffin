create table t1 (a int not null, b other, c other, primary key (a));
create unique index i1 on t1(c);
insert into t1 values (1, 'one', 'i');
insert into t1 values (2, 'two', 'ii');
create table t2 (a int not null, b other, c other, primary key (a));
create unique index i2 on t2(c);
insert into t2 values (1, 'one', 'i');
insert into t2 values (2, 'two', 'ii');
insert into t2 values (3, 'three', 'iii');
