create table t1 (a int not null, primary key (a));
create table t2 (a int not null, b int, primary key (a));
create table t2x (b int not null, primary key (b));
select t1.a from (select * from (select * from t1 join t2 on t1.a = t2.a) x join t2x on x.b = t2x.b) y;
