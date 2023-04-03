create table t2 (a int not null, primary key (a)) engine InnoDB;
rollback;
insert into t2 values (3);
commit;
select * from t2;
create table t1 (id int not null, f int, primary key (id), foreign key (f) references nonexistent (x)) engine InnoDB;
commit;
drop table t1;
begin transaction;
