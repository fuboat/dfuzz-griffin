create table t3 (a int not null, b other, primary key (a));
create table t4 (c other, d other);
drop table t5;
insert into t3 (a, b) select c, d from t4;
select count(*) from t3;
commit;
