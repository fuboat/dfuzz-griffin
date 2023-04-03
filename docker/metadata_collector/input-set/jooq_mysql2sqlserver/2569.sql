create table p2 (f1 int not null, f2 int, primary key (f1)) engine INNODB;
insert into p2 values (1, 0);
select * from p2;
drop table p2;
create table p2 (f1 int not null, f2 int, primary key (f1)) engine INNODB;
insert into p2 values (1, 0);
select * from p2;
