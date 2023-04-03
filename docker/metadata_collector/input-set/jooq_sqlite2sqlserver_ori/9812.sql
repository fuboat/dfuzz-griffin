create table t1 (x other, y other);
insert into t1 values (1, null);
insert into t1 values (2, null);
select distinct x, y from t1;
create unique index i1 on t1(x, y);
create table t2 (x other, y NOT null);
create unique index t2x on t2(x);
create unique index t2y on t2(y);
