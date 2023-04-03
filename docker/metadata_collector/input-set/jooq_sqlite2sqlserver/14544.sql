create table t1 (a TEXT, b TEXT);
insert into t1 values (1, 2);
select * from t1;
create table t1b (x text not null, y TEXT, primary key (x));
insert into t1b values ('abc', 'def'), ('ghi', 'jkl'), ('mno', 'pqr');
