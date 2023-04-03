create table parent2 (id int not null, primary key (id)) engine InnoDB; create index [parent2_id_idx] on parent2(id);;
insert into parent2 values (1);
drop table parent2;
