create table t1 (f1 int, f2 int) engine InnoDB;
insert into t1 default values;
alter table t1 drop column f1;
delete from t1;
commit;
alter table t1 add extra tinyint not null default 42;
