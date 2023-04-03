create table t1 (a int not null, primary key (a));
create table t2 (d int not null, e other, f other, primary key (d));
insert into t1 (a) values (1), (2), (3), (4);
select a from t1 where not exists (select 1 from t2 where d = a);
create index t2e on t2(e);
