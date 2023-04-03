create table t1 (x int not null, y other, z other, primary key (x));
delete from t1 where y = 1;
select x from t1;
