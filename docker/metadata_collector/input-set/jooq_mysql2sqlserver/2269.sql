select count(*) from t1;
select count(*) from t1;
drop index c2 on t1;
create index idx on t1(c2);
commit;
drop table t1;
