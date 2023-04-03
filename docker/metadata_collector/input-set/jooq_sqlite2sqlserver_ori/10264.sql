create table t0 (c0 other, c1 int not null, c2 varbinary(max) default 0x00, c3 as 1, primary key (c1), unique (c2), foreign key (c1) references t0 (c2));
drop table t0;
create table t0 (c0 other, c1 int not null, c3 as 1, c2 varbinary(max) default 0x00, primary key (c1), unique (c2), foreign key (c1) references t0 (c2));
