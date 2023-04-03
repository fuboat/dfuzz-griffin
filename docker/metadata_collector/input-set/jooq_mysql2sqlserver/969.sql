create table t2 (f1 int) engine InnoDB;
insert into t2 values (1), (2), (3), (4), (5);
select case when count(*) = 5 then 1 when not (count(*) = 5) then 0 end from t1;
insert into t2 values (1), (2), (3), (4), (5);
insert into t2 values (1), (2), (3), (4), (5);
select case when count(*) = 5 then 1 when not (count(*) = 5) then 0 end from t1;
insert into t2 values (1), (2), (3), (4), (5);
insert into t2 values (1), (2), (3), (4), (5);
select * into t1 from t2;
