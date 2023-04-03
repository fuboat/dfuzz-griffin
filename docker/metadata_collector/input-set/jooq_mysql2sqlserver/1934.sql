create table child (id int, parent_id int, constraint constraint_test foreign key (parent_id) references parent (id) on delete cascade) engine INNODB; create index par_ind on child(parent_id);;
drop table child;
drop table parent;
create table child (id int, parent_id int, constraint constraint_test foreign key (id, parent_id) references parent (id, newid) on delete cascade) engine INNODB; create index par_ind on child(parent_id);;
insert into parent values (1, 9);
drop table child;
drop table parent;
