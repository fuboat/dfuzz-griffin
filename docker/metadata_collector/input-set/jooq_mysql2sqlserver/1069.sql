create table t2 (f1 int not null, primary key (f1)) engine MyISAM;
insert into t2 values (1);
insert into t2 values (2), (3);
insert into t2 select * from (select 4) x union all select * from (select 5) x;
update t2 set f1 = 9 where f1 = 1;
delete from t2 where f1 = 9;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from t2;
drop table t2;
