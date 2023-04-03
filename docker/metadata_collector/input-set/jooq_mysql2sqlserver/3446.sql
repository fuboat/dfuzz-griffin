create table t1 (c1 char(255) default null) default charset utf32; create index c1 on t1(c1);;
insert into t1 (c1) values ('insert into t1');
drop table t1;
