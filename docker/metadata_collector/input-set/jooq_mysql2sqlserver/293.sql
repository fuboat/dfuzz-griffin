create table ti (a int not null, b text, primary key (a)) engine Innodb;
create table tm (a int not null, b text, primary key (a)) engine MyISAM;
insert into tm values (1, [me too!]);
