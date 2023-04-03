create table t1 (x other);
create view v1 as select x from t1;
create table t3 (z other);
insert into t1 (rowid, x) values (1, 1);
insert into t2 (y) values (2);
insert into t3 (rowid, z) values (3, 3);
