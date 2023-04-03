create table t1 (x other, y other);
insert into t1 values (1, 2);
create view v1 as with x1 as (select y, x from t1) select * from (select * from x1) [alias_124728519];
select * from v1;
create view v3 as select * from main.t1;
with t1(a, b) as (select 3, 4) select * from v3;
create view v2 as select * from t1;
with t1(a, b) as (select 3, 4) select * from v2;
