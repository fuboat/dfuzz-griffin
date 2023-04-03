insert into t0 (c1) values (0);
insert into t1 select * from t0;
select * from t1;
