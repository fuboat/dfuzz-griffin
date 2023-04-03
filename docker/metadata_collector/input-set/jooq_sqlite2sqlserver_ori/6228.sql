create table t0 (c0 real, c1 other);
insert into t0 (c0, c1) values ('xyz', 11), ('uvw', 22);
update t0 set c1 = 345;
select * from t0;
