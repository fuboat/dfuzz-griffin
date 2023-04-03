create table t2 (a varchar(255)) engine innodb;
insert into t2 values (replicate('tempsecret', 12));
