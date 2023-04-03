create table t1 (a TEXT not null, b TEXT not null, c TEXT not null, d TEXT, primary key (a, b, c));
select d from t1 where (a = 1 and c = 32);
select d from t1 where (a = 1 and c = 32);
create table t2 (a TEXT not null, b TEXT not null, c TEXT not null, d TEXT, primary key (a, b, c));
select d from t2 where (a = 1 and c = 32);
select d from t2 where (a = 1 and c = 32);
