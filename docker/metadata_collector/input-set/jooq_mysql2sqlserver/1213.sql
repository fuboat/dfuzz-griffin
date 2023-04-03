create table parent (id int not null, primary key (id)) engine InnoDB; create index [parent_id_idx] on parent(id);;
create table child (id int identity(1, 1) not null, parent_id int, primary key (id)) engine InnoDB;
insert into parent values (1);
drop table child;
drop table parent;
