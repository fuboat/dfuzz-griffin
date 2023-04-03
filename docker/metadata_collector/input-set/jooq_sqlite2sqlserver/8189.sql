create table t1 (a int not null, b char(1), d float, primary key (a));
insert into t1 values (1, 'A', cast(5.4 as numeric)), (2, 'B', cast(5.55 as numeric)), (3, 'C', cast(8.0 as numeric)), (4, 'D', cast(10.25 as numeric)), (5, 'E', cast(10.26 as numeric)), (6, 'N', null), (7, 'N', null);
