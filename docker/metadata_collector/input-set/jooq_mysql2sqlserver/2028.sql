commit;
rollback;
rollback;
rollback;
create table t3 (id int not null, c2 int, v2 as c2, primary key (id), unique (v2)) engine InnoDB;
insert into t3 (id, c2) values (1, 1);
