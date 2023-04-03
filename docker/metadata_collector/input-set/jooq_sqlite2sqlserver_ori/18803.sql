create table t0 (c0 text);
create view v0(c0) as select t0.c0 from t0;
insert into t0 (c0) values ('0');
select case when 0 in (c0) then 1 when not (0 in (c0)) then 0 end from t0;
select case when 0 in (c0) then 1 when not (0 in (c0)) then 0 end from (select c0 from t0) [alias_60878627];
