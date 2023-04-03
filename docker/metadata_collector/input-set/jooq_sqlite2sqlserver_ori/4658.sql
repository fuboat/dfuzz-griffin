create table t1 (x int not null, y other, primary key (x));
create index t1y on t1(y) where y is not null;
insert into t1 (x) values (1), (2);
