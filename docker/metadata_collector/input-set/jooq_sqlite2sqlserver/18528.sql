create table t1 (t1_id int not null, primary key (t1_id));
create table t2 (t2_id int not null, primary key (t2_id));
create table t3 (t3_id int not null, primary key (t3_id));
insert into t1 values (1), (3), (5);
insert into t2 values (3), (5);
insert into t3 values (10), (11), (12);
select t1.* from t1, t2 where (t1_id = t2_id and t1_id in (select (t1_id + row_number() over (order by t1_id)) from t3));
select t1.* from t1, t2 where (t1_id = t2_id and t1_id in (select row_number() over (order by t1_id) from t3));
