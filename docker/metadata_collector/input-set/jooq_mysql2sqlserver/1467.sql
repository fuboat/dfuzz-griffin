create table t1 (id int identity(1, 1) not null, primary key (id));
create table t2 (id int identity(1, 1) not null, primary key (id));
create table slave_only (id int identity(1, 1) not null, primary key (id));
insert into slave_only values (null);
create trigger t1i on t1 after insert as for each row begin  insert into slave_only values (null); end;;
insert into t2 values (null);
insert into t1 values (null);
