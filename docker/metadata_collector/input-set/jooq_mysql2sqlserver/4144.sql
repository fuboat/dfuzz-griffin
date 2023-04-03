create global temporary table t2 (keyc int not null, c1 char(100), c2 char(100), primary key (keyc)) engine innodb; create index sec_index on t2(c1);;
create global temporary table t1 (keyc int not null, c1 char(100), c2 char(100), primary key (keyc)) engine innodb; create index sec_index on t1(c1);;
