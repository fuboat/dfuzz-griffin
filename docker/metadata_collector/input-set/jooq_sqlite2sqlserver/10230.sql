create table blobs (id int not null, data varbinary(max), primary key (id));
create table t1 (id int not null, data varbinary(max), primary key (id));
commit;
update t1 set data = (cast(data as varchar(max)) + '') where id = 3;
delete from t1 where id = 14;
update t1 set id = 102 where id = 15;
insert into t1 select null, data from t1;
delete from t1 where (id >= 1 and id <= 25);
delete from t1;
