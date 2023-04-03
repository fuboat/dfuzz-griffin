create table t2 (a TEXT, b TEXT, c TEXT);
create index i2 on t2(a);
insert into t2 values (11, 2, 3);
insert into t2 values (22, 3, 4);
commit;
select rowid, * from t2;
select rootpage from sqlite_master where name = 'i2';
