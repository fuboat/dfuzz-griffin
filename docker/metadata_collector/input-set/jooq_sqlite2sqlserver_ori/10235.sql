create table t1 (k int not null, v other, primary key (k));
delete from t1 where k = 10;
delete from t1 where k = 9;
