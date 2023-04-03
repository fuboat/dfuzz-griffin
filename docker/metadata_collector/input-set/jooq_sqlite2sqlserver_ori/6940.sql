create table t1 (x other, y text collate nocase);
create index t1yx on t1(y, x);
