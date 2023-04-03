create table t1 (a int);
insert into t1 values (1), (2), (2), (3);
drop table t1;
create table t1 (a int not null, primary key (a));
select * from t1 order by a;
drop table t1;
