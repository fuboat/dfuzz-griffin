select name from sqlite_master;
select name from sqlite_master;
create table tablename (x other);
create table t1 (a VARINT, b varbinary(max), c varchar(16));
insert into t1 values (1, 2, 3);
insert into t1 values ('one', 'two', null);
insert into t1 values (1.2, 1.3, 1.4);
select * from t1;
select a, sum(b), max(c) from t1 group by a;
