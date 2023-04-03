create table t1 (f1 int) engine InnoDB;
alter table t1 add primary key (f1);
select case when count(*) = 200000 then 1 when not (count(*) = 200000) then 0 end from t1;
select case when max(f1) = 199999 then 1 when not (max(f1) = 199999) then 0 end from t1;
select case when max(f1) = 199999 then 1 when not (max(f1) = 199999) then 0 end from t1;
drop table t1;
