drop table t;
create table t2 (b int, foreign key (b) references t1 (pk)) engine InnoDB;
insert into t1 values (1, [mariadb]);
begin transaction;
create table t1 (b char(12)) engine InnoDB; create index [t1_b_idx] on t1(b);;
drop table t1;
