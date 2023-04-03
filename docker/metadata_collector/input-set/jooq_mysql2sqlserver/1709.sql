create table t1 (f1 bigint not null, f2 int not null, f3 int not null, primary key (f1)) engine InnoDB; create index [t1_f1_idx] on t1(f1); create index idx_1 on t1(f2); create index [t1_f2_f3_idx] on t1(f2, f3);;
create table t2 (f1 int not null) engine innodb;
insert into t2 values (1);
insert into t2 values (1);
insert into t2 values (1);
