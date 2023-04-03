create table t1 (c1 time null, c2 time null);
insert into t1 values (current_timestamp, current_timestamp);
drop table t1;
create table t1 (c1 datetime2 null, c2 datetime2 null);
insert into t1 values (current_timestamp, current_timestamp);
drop table t1;
create table t1 (c1 datetime2 null, c2 datetime2 null);
insert into t1 values (current_timestamp, current_timestamp);
drop table t1;
