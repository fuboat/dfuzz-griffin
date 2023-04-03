create table t2 (f2 int not null, primary key (f2)) engine innodb;
create table t3 (f3 int not null, primary key (f3), foreign key (f3) references t2 (f2)) engine innodb;
insert into t2 values (1), (2), (3), (4), (5);
insert into t3 values (1), (2), (3), (4), (5);
select * from t3 where f3 not in (select f2 from t2);
drop table t3;
drop table t2;
