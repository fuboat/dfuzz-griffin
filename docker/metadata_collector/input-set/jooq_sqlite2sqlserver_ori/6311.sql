create table Parent (id int not null, primary key (id));
create table Child (id int not null, parent_id int, primary key (id), foreign key (parent_id) references Parent (id));
