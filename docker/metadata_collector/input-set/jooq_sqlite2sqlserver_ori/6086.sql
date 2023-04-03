create table t1 (a int not null, b other, c other, primary key (a));
create index x1 on t1(b, c);
insert into t1 (a, b, c) select (a + 1), 1, c from t1;
insert into t1 (a, b, c) select (a + 2), 1, c from t1;
insert into t1 (a, b, c) select (a + 10), 2, c from t1 where b = 1;
insert into t1 (a, b, c) select (a + 20), 3, c from t1 where b = 1;
delete from t1 where b = 2;
select a from t1 where b = 2;
