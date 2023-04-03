create table t1 (a TEXT, b TEXT);
create table t2 (c TEXT, d TEXT);
select max(t1.a), (select 'xyz' from (select * from t2 where 0 <> 0) [alias_76572257] where t1.b = 1) from t1;
