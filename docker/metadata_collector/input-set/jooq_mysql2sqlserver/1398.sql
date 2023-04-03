create table t3 (a int not null, b varchar(10), primary key (a)) engine InnoDB;
create table t1 (a int not null, b varchar(10), primary key (a));
insert into t1 values (1, [initial]);
insert into t3 values (101, [initial 1]);
create table t2 (a int not null, b varchar(10), primary key (a)) engine InnoDB;
insert into t2 values (1, [initial]);
select * from t2 order by a;
select * from t3 order by a;
drop table t3;
