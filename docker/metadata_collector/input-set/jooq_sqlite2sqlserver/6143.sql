create table t1 (a TEXT, b TEXT);
create table t2 (x TEXT not null, y TEXT not null, primary key (x, y));
create index i1 on t1(a);
create index i2 on t2(y);
