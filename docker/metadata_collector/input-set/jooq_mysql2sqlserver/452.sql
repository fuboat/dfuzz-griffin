create table t1 (a int not null) engine CSV;
alter table t1 add b char(5) not null;
alter table t1 drop column b;
alter table t1 alter column a bigint not null;
drop table t1;
create table t1 (a int not null) engine CSV;
drop table t1;
