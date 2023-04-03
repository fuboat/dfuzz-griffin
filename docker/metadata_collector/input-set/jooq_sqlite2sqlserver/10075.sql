create table t0 (c0 real, c1 as c0);
insert into t0 (c0) values (1);
select * from t0 group by c0;
