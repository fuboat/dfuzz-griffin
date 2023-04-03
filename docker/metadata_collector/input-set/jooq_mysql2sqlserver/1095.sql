create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
insert into t1 values (123);
create table t2 (f1 varchar(256)) engine InnoDB;
insert into t2 values (replicate('a', 256));
update t1 set f1 = 234;
update t2 set f1 = replicate('b', 256);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2 where f1 = replicate('b', 256);
drop table t2;
