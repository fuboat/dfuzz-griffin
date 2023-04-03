create table t1 (x UNIQUE);
create table t2 (y other);
insert into t2 values ('hello');
insert into t2 values (null);
select * from t1;
