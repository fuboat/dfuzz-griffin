create table t1 (c1 varchar(30) not null, c2 varchar(20) not null, c3 varchar(10) not null);
alter table t1 add primary key (c1, c2);
drop table t1;
create table t1 (c1 binary(30) not null, c2 binary(20) not null, c3 binary(10) not null);
alter table t1 add primary key (c1, c2);
drop table t1;
create table t1 (c1 varbinary(30) not null, c2 varbinary(20) not null, c3 varbinary(10) not null);
alter table t1 add primary key (c1, c2);
drop table t1;
