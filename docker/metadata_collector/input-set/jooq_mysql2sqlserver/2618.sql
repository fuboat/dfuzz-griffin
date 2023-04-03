create table t2 (f1 int not null, primary key (f1));
create table t3 (f1 int not null, primary key (f1));
save transaction event_logging;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t3;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t3;
drop table t2;
drop table t3;
