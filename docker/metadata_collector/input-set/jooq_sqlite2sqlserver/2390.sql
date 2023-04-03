create table t1 (a TEXT, b TEXT, c TEXT, d TEXT);
create index t1a on t1(a);
create index t1b on t1(b);
create index t1cd on t1(c, d);
