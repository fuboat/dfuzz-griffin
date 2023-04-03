create table t1 (a int not null, b text, primary key (a));
insert into t1 values (1, '01');
insert into t1 (b) select b from t1;
select b from t1 where rowid = 2;
