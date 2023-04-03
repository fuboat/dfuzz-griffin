create table t1 (c1 int not null, c2 text, primary key (c1));
insert into t1 values (3, 'a');
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 text, primary key (c1));
insert into t1 values (3, 'a');
select * from t1 order by c1;
drop table t1;
