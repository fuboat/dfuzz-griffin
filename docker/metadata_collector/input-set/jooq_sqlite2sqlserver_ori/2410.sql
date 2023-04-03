create table t2 (x other, y other, z other);
create view v2 as select (x + y) a, (y + z) b from t2;
select a, b from v2;
select b, a from v2;
