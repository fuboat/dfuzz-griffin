create table t2 (c1 int identity(1, 1) not null, old1 tinyint, new1 tinyint, old2 tinyint, new2 tinyint, primary key (c1));
create table t3 (c1 tinyint not null, c2 tinyint, primary key (c1));
insert into t3 values (1, 0);
create table t1 (c1 smallint not null, c2 smallint, primary key (c1));
insert into t1 values (1, 1), (2, 2), (3, 3), (4, 4), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
