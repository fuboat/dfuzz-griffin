create table t1 (a int not null, primary key (a));
insert into t1 (a) values (10);
alter table t1 add b int;
select * from t1 where (a = 20 or (a = 10 and b = 10));
select 'X' dummy into dual;
