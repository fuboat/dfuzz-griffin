create table t1 (a TEXT not null, b TEXT, c TEXT, primary key (a));
update t1 set b = (b * 2);
update t1 set a = (c + 5);
commit;
select a from t1 order by b;
