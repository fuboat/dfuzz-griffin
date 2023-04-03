create table t1 (a text);
delete from t1 where rowid = 1;
commit;
select count(*) from t1;
