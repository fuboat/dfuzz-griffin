create table t3 (a int not null, b int, C int, primary key (a), constraint fk2 foreign key (b) references t3 (a)) row_format compact engine INNODB; create index [t3_b_idx] on t3(b);;
insert into t3 values (1, 1, 1), (2, 2, 2), (3, 3, 3);
drop table t3;
