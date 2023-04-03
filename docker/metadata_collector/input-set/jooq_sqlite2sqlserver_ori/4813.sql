create table t1 (a int not null, b other, primary key (a));
delete from t1 where rowid > (select (max(a) / 2) from t1);
drop table t1;
create table t1 (a int not null, b other, primary key (a));
