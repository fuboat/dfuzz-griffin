create table t1 (a int not null, b text, primary key (a)) engine Innodb;
create table t2 (a int not null, b text, primary key (a)) engine Myisam;
insert into t2 values (2, replicate([x], 4100));
insert into t1 values (30, replicate([x], 4100));
insert into t1 values (31, replicate([x], 4100));
