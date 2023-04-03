create table t2 (id int not null, primary key (id)) engine InnoDB;
insert into t2 values (1);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from t2;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2;
drop table t2;
