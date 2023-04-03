insert into infoschema_buffer_test values (9);
create index idx on infoschema_buffer_test(col1);
select * from INFORMATION_SCHEMA.INNODB_BUFFER_PAGE where TABLE_NAME like '%infoschema_buffer_test%';
create table infoschema_parent (id int not null, primary key (id)) engine INNODB;
create table infoschema_child (id int, parent_id int, foreign key (parent_id) references infoschema_parent (id) on delete cascade) engine INNODB; create index par_ind on infoschema_child(parent_id);;
drop table infoschema_child;
drop table infoschema_parent;
