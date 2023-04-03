create table t1 (pk int not null, c varchar(256), primary key (pk));
select * into t2 from t1;
create table [table10_int_autoinc] ([col_int_key] int, pk int identity(1, 1) not null, [col_int] int, primary key (pk)) engine innodb; create index [table10_int_autoinc_col_int_key_idx] on [table10_int_autoinc]([col_int_key]);;
insert into table10_int_autoinc values (null, null, -474021888), (1, null, null), (1141047296, null, null), (null, null, null), (null, null, 1), (null, null, 9), (0, null, 1225785344), (null, null, 1574174720), (2, null, null), (6, null, 3);
create table [table1_int_autoinc] ([col_int_key] int, pk int identity(1, 1) not null, [col_int] int, primary key (pk)) engine innodb; create index [table1_int_autoinc_col_int_key_idx] on [table1_int_autoinc]([col_int_key]);;
create table [table0_int_autoinc] ([col_int_key] int, pk int identity(1, 1) not null, [col_int] int, primary key (pk)) engine innodb; create index [table0_int_autoinc_col_int_key_idx] on [table0_int_autoinc]([col_int_key]);;
insert into table1_int_autoinc values (4, null, null);
