create table t1 (a other, b other, c other);
create index t1abc on t1(a, b, c);
create index t1bca on t1(b, c, a);
insert into t1 values (56, 1119, 1115);
insert into t1 values (57, 1147, 1137);
insert into t1 values (100, 1050, 1023);
insert into t1 values (101, 1050, 1023);
select * from t1 where ((b = 1137 and c in (97, 98)) or (b = 1119 and c in (1115, 1023)));
