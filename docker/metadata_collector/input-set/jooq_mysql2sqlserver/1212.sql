create table parent (id int identity(1, 1) not null, f2 int, primary key (id)) engine InnoDB;
create table child (id int identity(1, 1) not null, parent_id int, primary key (id)) engine InnoDB;
insert into parent values (1, 0);
select count(*) from parent;
select count(*) from child;
select count(*) from parent;
select count(*) from child;
drop table child;
drop table parent;
