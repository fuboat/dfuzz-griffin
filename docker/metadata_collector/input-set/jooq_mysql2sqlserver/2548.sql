create table [t2] ([b] int) engine innodb;
create table [t3] ([c] int) engine innodb;
insert into t2 values (2);
insert into t3 values (3);
select * from t2;
select * from t3;
