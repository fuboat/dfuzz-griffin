create table t1 (x int not null, primary key (x));
insert into t1 values (-1);
select count(*) from t1;
delete from t1;
