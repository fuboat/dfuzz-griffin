create table t2 (f1 varchar(max)) engine InnoDB;
insert into t2 values (null);
insert into t2 values ('');
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from t2;
select case when f1 is null then 1 else 0 end from t2 where f1 is null;
select case when f1 = '' then 1 when not (f1 = '') then 0 end from t2 where f1 is not null;
update t2 set f1 = '' where f1 is null;
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from t2 where f1 = '';
drop table t2;
