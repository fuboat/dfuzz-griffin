create table t1 (x TEXT);
select * from t1;
select * from t1 order by rowid;
create table t2 (x TEXT);
insert into t2 values ('tricked you!');
