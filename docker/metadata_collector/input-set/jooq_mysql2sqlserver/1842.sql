create table t1 (a int not null, b geometry not null, d int) engine innodb; create index c on t1(b); create index d on t1(d);;
drop table t1;
