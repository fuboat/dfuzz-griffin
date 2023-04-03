create table t1 (a other, b other);
create unique index i1 on t1(b, a);
create unique index i2 on t1(a);
