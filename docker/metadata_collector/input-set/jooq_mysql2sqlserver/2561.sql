create table t1 (f1 int not null, f2 char(1), primary key (f1));
insert into t1 values (1, 'a');
insert into t1 values (2, 'a');
begin transaction;
update t1 set f2 = 'b' where f1 = 1;
select * from t1 with (rowlock, updlock) where f1 = 2;
