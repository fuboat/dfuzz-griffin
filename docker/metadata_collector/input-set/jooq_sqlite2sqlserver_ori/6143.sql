create table t1 (a other, b other);
create table t2 (x other not null, y other not null, primary key (x, y));
create index i1 on t1(a);
create index i2 on t2(y);
