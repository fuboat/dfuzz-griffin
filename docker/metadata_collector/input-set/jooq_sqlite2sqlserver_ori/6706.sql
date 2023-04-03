create table t1 (x other);
select * from t1;
select * from t1 order by rowid;
create table t2 (x other);
insert into t2 values ('tricked you!');
