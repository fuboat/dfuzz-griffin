create table t2 (pk int identity(1, 1) not null, col_int_nokey int not null, col_varchar_nokey varchar(1) not null, col_varchar_key as (cast(col_varchar_nokey as varchar(max)) + cast(col_varchar_nokey as varchar(max))), primary key (pk), unique (col_varchar_key));
insert into t2 (col_int_nokey, col_varchar_nokey) values (1, 'c'), (8, 'm'), (9, 'd'), (6, 'y'), (1, 't'), (2, 's'), (4, 'r');
