create table t1 (a other, b other, c other, d int not null, primary key (d));
create table t2 (a other, b other, c other, d int not null, primary key (d));
insert into t1 (a, b, c, d) values (1, 2, 3, 100), (4, 5, 6, 101);
insert into t2 (a, b, c, d) values (1, 100, 3, 1000), (4, 101, 6, 1001);
create index t1a on t1(a);
create index t2a on t2(a, b, c);
update sqlite_master set sql = 'CREATE INDEX t2a ON t2(a)' where name = 't2a';
