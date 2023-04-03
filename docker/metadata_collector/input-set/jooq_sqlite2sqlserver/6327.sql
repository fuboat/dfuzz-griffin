create table t0 (c0 TEXT);
create table t1 (c1 TEXT);
insert into t1 (c1) values (0);
select 2 from t1 left outer join t0 on not (c0 = null and 0x = 0);
