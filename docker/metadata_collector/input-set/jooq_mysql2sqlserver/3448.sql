create table t2 (count int not null) engine InnoDB;
create table t3 (count int not null) engine InnoDB;
create trigger trg on t2 after insert as for each row begin  insert into t3 values (1); end;;
