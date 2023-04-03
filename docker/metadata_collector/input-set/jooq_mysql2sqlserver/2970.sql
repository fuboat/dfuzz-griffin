create table t2 (b int not null);
create table t3 (c int not null);
create table t4 (d int not null);
insert into t2 values (2);
insert into t3 values (3);
insert into t4 values (4);
create view v2 as select t2.b from t2;
create view v3 as select t3.c from t3;
create view v4 as select t4.d from t4;
