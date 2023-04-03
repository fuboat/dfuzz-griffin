create table t1 (a other);
create table t2 (b int not null, c int, primary key (b));
select distinct * from t1 left outer join t2 on (b = c and b = (select a from t1)) where c > 10;
