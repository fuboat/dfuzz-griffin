create table t4 (m int identity(1, 1) not null, n TEXT, primary key (m));
create table t5 (o TEXT, p int identity(1, 1) not null, primary key (p));
insert into t5 values (100, 200);
select * from sqlite_sequence;
