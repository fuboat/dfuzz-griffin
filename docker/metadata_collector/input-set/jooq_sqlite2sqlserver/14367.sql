create view v0(c) as select max((select count(a) over (order by 1))) from t0;
select c from v0 where c between 10 and 20;
drop view v0;
create view v0(c) as select max((select count(a) over (order by 1234))) from t0;
select c from v0 where c between -10 and 20;
