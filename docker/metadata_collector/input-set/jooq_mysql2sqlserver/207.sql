create table t1 (a int identity(1, 1) not null, b char(3), primary key (a));
insert into t1 values (null, [a]);
insert into t1 values (null, [b]);
insert into t1 values (null, [d]);
insert into t1 values (null, [e]);
