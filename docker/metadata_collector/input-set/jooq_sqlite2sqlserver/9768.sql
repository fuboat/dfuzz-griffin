create table t1 (a TEXT not null, b TEXT, primary key (a));
create index i1 on t1(a);
create table t2 (x TEXT, y TEXT);
insert into t2 values (1, 2);
commit;
insert into t2 values (3, 4);
select * from t2;
