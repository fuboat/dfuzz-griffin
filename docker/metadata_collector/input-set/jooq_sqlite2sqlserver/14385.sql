create table t1 (a int not null, b text, primary key (a));
create table t2_a (k int not null, v text, primary key (k));
create table t2_b (k int not null, v text, primary key (k));
create view t2 as select * from t2_a union all select * from t2_b;
select 1 from t1 join t1 on t1.a = t1.a where (a = 1 or (a = 2 and (select 4 from t2, (select top 9223372036854775807 5 from t1 order by a) [alias_42923686] where a = 1) <> 0));
