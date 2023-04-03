create table t1 (a TEXT not null, b TEXT not null, primary key (a, b));
create table t2 (a TEXT not null, b TEXT not null, primary key (a, b));
insert into t1 values (1, 2), (3, 4), (5, 6);
insert into t2 select * from t1;
