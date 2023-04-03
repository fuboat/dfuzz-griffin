create table t4 (m int identity(1, 1) not null, n other, primary key (m));
create table t5 (o other, p int identity(1, 1) not null, primary key (p));
insert into t5 values (100, 200);
select * from sqlite_sequence;
