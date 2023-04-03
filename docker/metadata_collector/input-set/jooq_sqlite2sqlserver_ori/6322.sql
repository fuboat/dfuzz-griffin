create table t13 (x other);
insert into t13 (rowid, x) values (1234, 5);
create table t14 (x int not null, primary key (x));
insert into t14 (x) values (100);
select * from t14 where x < 'a' order by rowid asc;
select * from t14 where x < 'a' order by rowid desc;
delete from t14;
