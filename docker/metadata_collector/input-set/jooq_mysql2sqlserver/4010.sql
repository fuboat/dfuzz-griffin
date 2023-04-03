create table to_be_evicted (a int not null, b int not null, primary key (a)) engine InnoDB;
insert into to_be_evicted values (1, 2), (2, 1);
insert into to_be_evicted values (3, 2);
drop table to_be_evicted;
