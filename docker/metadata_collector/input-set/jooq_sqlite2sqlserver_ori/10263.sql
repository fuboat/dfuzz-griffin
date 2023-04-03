create table t1 (aa other, bb AS, unique (bb));
insert into t1 values (17);
create table t2 (cc other);
insert into t2 values (41);
select * from t2 join t1 on 1 = 1 where (t1.bb = t1.aa and t1.bb = 17);
create table t3 (aa int not null, bb as aa, primary key (aa));
insert into t3 values (1);
select 100, * from t3;
select 200, * from t3;
