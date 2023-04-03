create table p2 (f1 int not null, f2 int, primary key (f1)) engine INNODB;
select * from p2;
create table gp2 (f1 int not null, f2 int, primary key (f1)) engine INNODB;
select * from gp2;
select * from p2;
select * from gp2;
select * from p2;
