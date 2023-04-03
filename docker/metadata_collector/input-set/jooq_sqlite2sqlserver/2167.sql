create table t1 (c int not null, d text, primary key (c));
insert into t1 values (1, 2);
create table t3_a (k int not null, v text, primary key (k));
insert into t3_a values (2, 'ii');
create table t3_b (k int not null, v text, primary key (k));
create view t3 as select * from t3_a union all select * from t3_b;
select * from t1, t3 order by k;
