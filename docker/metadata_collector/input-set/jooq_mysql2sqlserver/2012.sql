select @@session.insert_id;
select @@session.insert_id;
select @@session.insert_id;
create table t1 (id int identity(1, 1) not null, primary key (id));
insert into t1 default values;
insert into t1 default values;
select * from t1;
drop table t1;
