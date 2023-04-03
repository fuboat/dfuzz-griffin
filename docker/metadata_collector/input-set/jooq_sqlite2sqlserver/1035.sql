create table t1 (a TEXT, b TEXT, c TEXT, unique (a));
update t1 set b = (b * 2);
update t1 set a = (c + 5);
commit;
select a from t1 order by b;
