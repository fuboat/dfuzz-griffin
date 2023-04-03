create table t1 (x int not null, b other, primary key (x));
create index t1x on t1(x);
insert into t1 (x, b) values ('funny', 'buffalo');
select type, name, '|' from sqlite_master;
create table t2 (b other not null, c other not null, primary key (b, c));
create unique index t2b on t2(b);
update t2 set b = 1 where b = '';
delete from t2 where b = 1;
