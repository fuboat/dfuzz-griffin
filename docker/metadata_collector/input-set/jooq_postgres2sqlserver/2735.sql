create table tab_freeze (id int not null, name char(3), x int, primary key (id));
insert into tab_freeze values (1, '111', 0);
insert into tab_freeze values (3, '333', 0);
drop table tab_freeze;
