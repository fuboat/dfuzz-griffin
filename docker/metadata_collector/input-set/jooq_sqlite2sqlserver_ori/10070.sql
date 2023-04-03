insert into t1 (a) values (10);
select coalesce(a, max((select 123))), count(a) from t1;
