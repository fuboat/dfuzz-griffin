create table t1 (x int not null, y TEXT, primary key (x));
select x, len(y) from t1 order by x;
