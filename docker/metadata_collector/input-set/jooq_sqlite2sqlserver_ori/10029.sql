create table t1 (a other not null, b other not null, c other not null, d other, primary key (a, b, c));
select d from t1 where (a = 1 and c = 32);
select d from t1 where (a = 1 and c = 32);
create table t2 (a other not null, b other not null, c other not null, d other, primary key (a, b, c));
select d from t2 where (a = 1 and c = 32);
select d from t2 where (a = 1 and c = 32);
