create table p (v varchar(20) not null, i int not null, primary key (v, i)) engine innodb character set utf8;
create table c (k int not null, v varchar(20), i int, primary key (k), foreign key (v, i) references p (v, i)) engine innodb character set utf8;
drop table p;
