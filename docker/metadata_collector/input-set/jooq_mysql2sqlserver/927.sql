create table t1 (c1 int not null, c2 varchar(12000), primary key (c1)) engine INNODB;
create table t2 (c1 int not null, primary key (c1)) engine INNODB;
begin transaction;
insert into t1 values (1, replicate('-', 10000));
commit;
insert into t2 values (1);
select * from t2;
select c1, len(c2) from t1;
select * from t2;
