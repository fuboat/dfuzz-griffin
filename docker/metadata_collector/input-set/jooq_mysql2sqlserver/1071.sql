create table t2 (i int not null, primary key (i));
commit;
commit;
insert into t2 values (1);
commit;
insert into t2 values (2);
commit;
drop table t2;
