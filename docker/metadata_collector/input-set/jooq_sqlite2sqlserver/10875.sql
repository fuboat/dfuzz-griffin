create table t1 (c1 text, c2 text);
commit;
select sum(len(c2)) from t1;
