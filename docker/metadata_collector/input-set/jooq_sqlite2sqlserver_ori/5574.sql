create table t1 (a int not null, b int, c varchar(1000), primary key (a));
create index t1b on t1(b);
insert into t1 (a, b, c) values (1, 2, 'count.test cases for NOT INDEXED');
update sqlite_stat1 set stat = '1000000 10' where idx = 't1b';
create table t7 (a int, b text, c varbinary(max), d real);
create table t8 (a int, b text, c varbinary(max), d real);
create index t8a on t8(a);
