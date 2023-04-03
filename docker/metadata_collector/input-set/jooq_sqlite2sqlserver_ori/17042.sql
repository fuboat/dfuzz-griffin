create table t2 (a other not null, b other, primary key (((a) collate nocase), a));
insert into t2 values (1, 'one');
select b from t2;
create table t3 (a other not null, b other, primary key (((a) collate nocase), a));
