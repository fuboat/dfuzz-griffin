create table t1 (a int not null, b other, primary key (a));
insert into t1 values (1, 'abcd');
insert into t1 values (2, 'BCDE');
insert into t1 values (3, 'cdef');
insert into t1 values (4, 'DEFG');
select rowid, (max(((b) collate nocase)) + '') from t1 group by rowid order by (max(((b) collate nocase)) + '');
