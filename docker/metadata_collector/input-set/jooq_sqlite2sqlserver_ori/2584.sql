create table parent (p text not null, primary key (p));
create table child (c int, unique (c), foreign key (c) references parent (p));
insert into child values (123);
insert into parent values ('123');
commit;
insert into parent values (1200);
insert into child values (456);
update parent set p = '456' where p = 1200;
commit;
