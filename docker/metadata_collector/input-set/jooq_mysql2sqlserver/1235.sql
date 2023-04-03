create table t2 (f1 int not null, primary key (f1)) engine InnoDB;
update t2 set f1 = 3 where f1 = 1;
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from t2;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2 where f1 = 3;
drop table t2;
