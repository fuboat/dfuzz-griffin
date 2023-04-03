commit;
delete from t1 where @poly1.STContains(c2) = 1;
commit;
select count(*) from t1;
select c1, c2.STAsText() from t1;
drop table t1;
