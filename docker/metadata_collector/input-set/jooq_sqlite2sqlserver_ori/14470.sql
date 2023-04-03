create table t1 (x other);
create table t2 (y other);
select case when rootpage >= 8192 then 1 when not (rootpage >= 8192) then 0 end from sqlite_master where tbl_name = 't2';
create table t3 (z other);
insert into t2 values ('hello');
rollback;
insert into t2 values ('goodbye');
select * from t2;
