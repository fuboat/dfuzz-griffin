create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (null, 2);
insert into t1 values (1, null);
insert into t1 values (null, null);
select case when exists (select 'not null') then 1 else 0 end;
select case when exists (select null from t1) then 1 else 0 end;
