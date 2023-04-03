create table t1 (id1 int not null, primary key (id1));
insert into t1 values (9999);
create table t2 (id2 int not null, primary key (id2));
insert into t2 values (12345);
insert into t2 values (54321);
select distinct id1 x, id1 y from t1, t2;
select count(*) from t1, t2 group by id1, id1;
