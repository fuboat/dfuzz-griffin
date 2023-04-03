create table child (c UNIQUE, foreign key (c) references parent (p));
select * from child;
insert into parent values (123);
select * from child;
