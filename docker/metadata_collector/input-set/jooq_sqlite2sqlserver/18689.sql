create table t1 (a int not null, primary key (a));
insert into t1 (a) values (9223372036854775807);
select 1 from t1 where a >= (9223372036854775807 + 1);
select case when a >= (9223372036854775807 + 1) then 1 when not (a >= (9223372036854775807 + 1)) then 0 end from t1;
