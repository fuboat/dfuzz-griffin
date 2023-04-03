insert into t0 (c0) values ('B');
create view v0(c0, c1) as select distinct t0.c0, 'a' from t0;
select count(*) from v0 where c1 >= c0;
select count(*) from v0 where not (not (c1 >= c0));
select count(*) from v0 where (c1 >= c0 or (0 + 0) <> 0);
