create table t1 (a int not null, b other, primary key (a));
create table t2 (a int not null, b other, primary key (a));
commit;
delete from t1;
rollback;
