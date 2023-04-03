create table tab1 (c1 int not null, c2 varchar(20), primary key (c1)) engine InnoDB;
insert into tab1 values (1, 'Innochecksum InnoDB1');
drop table tab1;
