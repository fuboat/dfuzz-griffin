create table t1 (a int not null, b varchar(2000), primary key (a));
insert into t1 values (20000, [A]);
select count(*) c from t1 group by b having c > 1;
drop table t1;
