create table t2 (x TEXT, y TEXT);
create index t2i1 on t2(x);
create table t3 (a int not null, b TEXT, c TEXT, primary key (a));
create index t3i1 on t3(b);
create index t3i2 on t3(c);
