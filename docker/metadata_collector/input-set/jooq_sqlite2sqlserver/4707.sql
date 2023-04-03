create table t1 (id int not null, primary key (id));
create table t2 (id int not null, c2 int, primary key (id));
create table t3 (id int not null, c3 int, primary key (id));
insert into t1 (id) values (456);
insert into t3 (id) values (1), (2);
select t1.id, x2.id, x3.id from t1 left outer join (select * from t2) x2 on t1.id = x2.c2 left outer join t3 x3 on x2.id = x3.c3;
