create table t2 (x other, y other);
insert into t2 values ('abc', 'xyz');
insert into t2 select (cast(x as varchar(max)) + cast(y as varchar(max))), (cast(y as varchar(max)) + cast(x as varchar(max))) from t2;
commit;
