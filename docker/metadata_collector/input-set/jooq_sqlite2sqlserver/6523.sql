create table t1 (a TEXT, b TEXT, c TEXT);
create index t1a on t1(a desc);
insert into t1 values (1, 2, 3);
insert into t1 values (2, 3, 4);
alter table t1 add d TEXT;
