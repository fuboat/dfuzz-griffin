create table t1 (a text, b int, c int, d int);
insert into t1 values ('abc', 123, 4, 5);
insert into t1 values ('xyz', 1, 'abcdefxyz', 99);
create index t1abc on t1(b, b, c);
