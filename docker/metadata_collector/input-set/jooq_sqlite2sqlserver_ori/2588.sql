create table t1 (a int not null, b other, primary key (a));
create table t2 (c int not null, d int default 1, primary key (c), foreign key (d) references t1 on delete set default);
insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
insert into t2 values (1, 2);
select * from t2;
delete from t1 where a = 2;
