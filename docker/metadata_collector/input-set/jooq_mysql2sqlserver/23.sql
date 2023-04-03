create table t1 (id int not null, col1 bigint not null, primary key (id), unique (col1)) engine InnoDB;
insert into t1 values (1, 1), (2, 2), (3, 3);
drop table t1;
