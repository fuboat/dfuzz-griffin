create table src (c1 int identity(1, 1) not null, c2 varchar(10) null, primary key (c1));
drop table dst;
drop table src;
create table src (c1 int identity(1, 1) not null, c2 binary(10) null, primary key (c1));
drop table dst;
drop table src;
create table src (c1 int identity(1, 1) not null, c2 varbinary(10) null, primary key (c1));
drop table dst;
drop table src;
