create table t1 (c char(2) not null) engine InnoDB;
insert into t1 values ('cd');
insert into t1 values ('ab'), ('ac');
commit;
select * from t1;
