create table t2 (a int identity(1, 1) not null, b geometrycollection default null, c decimal(10), primary key (a));
insert into t2 (c) values (null);
