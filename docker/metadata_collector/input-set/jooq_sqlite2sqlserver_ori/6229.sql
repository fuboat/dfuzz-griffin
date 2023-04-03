create table t0 (c0 text);
create index i0 on t0(case when 0 like coalesce(c0, 0) then 1 when not (0 like coalesce(c0, 0)) then 0 end);
insert into t0 (c0) values (0), (0);
select * from t0;
