create table t1 (x int not null, y other, primary key (x));
select x, len(y) from t1 order by x;
