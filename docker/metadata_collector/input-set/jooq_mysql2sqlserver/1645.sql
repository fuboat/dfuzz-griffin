create table t2 (t2_int int not null, t2_int2 int, primary key (t2_int)) engine INNODB;
insert into t1 default values;
select * from t1 t1a where not exists (select * from t1 t1b where t1b.t1_int not in (select t2.t2_int from t2 where (t1b.t1_time like t1b.t1_int or (t1b.t1_time <> t2.t2_int2 and 6 = 7))));
