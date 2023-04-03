begin transaction;
select count(*) from t1 where t1.c2.STWithin(@g1) = 1;
commit;
drop table t1;
