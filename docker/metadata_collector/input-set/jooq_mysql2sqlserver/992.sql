create table parent (id int not null, primary key (id)) engine InnoDB;
create table child (id int not null, j int default 0, parent_id int, primary key (id), foreign key (parent_id) references parent (id) on delete cascade) engine InnoDB;
insert into parent values (1);
insert into child values (1, 0, 1);
select * from child;
drop table child;
drop table parent;
