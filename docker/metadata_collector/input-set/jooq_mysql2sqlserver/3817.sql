drop procedure if exists sp1;
create table t2 (i int null);
create table t3 (id int not null, data int null, primary key (id));
insert into t2 values (1), (2), (3);
select * from t2 order by i;
select * from t3 order by id;
