create table t1 (a int not null, b TEXT, primary key (a));
select b from t1 where a = 10001;
