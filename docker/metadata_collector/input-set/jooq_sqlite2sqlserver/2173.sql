create table t1 (a int not null, b TEXT, primary key (a));
create table log (t TEXT);
insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
insert into t1 values (3, 'three');
delete from t1 where a = 1;
select * from log order by rowid;
