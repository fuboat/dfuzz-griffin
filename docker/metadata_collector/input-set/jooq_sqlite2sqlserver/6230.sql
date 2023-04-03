create table t1 (a text, b int not null, primary key (b));
insert into t1 values (1, 2);
select * from t1;
