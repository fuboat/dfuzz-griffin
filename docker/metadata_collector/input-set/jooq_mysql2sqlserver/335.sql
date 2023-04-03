create table t1 (c1 time not null, c2 time null, c3 date, primary key (c1), unique (c2)) engine innodb;
insert into t1 values ('8:29:45', null, '2009-02-01');
drop table [t1];
