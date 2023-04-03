create table t1 (x other);
insert into t1 values ('ALFKI');
insert into t1 values ('ANATR');
create table t2 (y other, z other);
create index t2y on t2(y);
insert into t2 values ('ANATR', '1997-08-08 00:00:00');
insert into t2 values ('ALFKI', '1997-08-25 00:00:00');
select (select top 9223372036854775807 y from t2 where x = y order by y, z) from t1;
