create table t0 (c0 TEXT);
create table t1 (c0 TEXT, c1 UNIQUE);
insert into t0 (c0) values (1);
insert into t1 (c0, c1) values (2, 3);
select count(*), avg(case when t1.c1 = 1 then 1 end) from t0, t1;
