create table t1 (a TEXT, b TEXT);
create table t2 (c TEXT, d TEXT);
create index t2_idx_00000064 on t2(d);
create index t2_idx_00000063 on t2(c);
create index t1_idx_00000061 on t1(a);
create index t1_idx_00000062 on t1(b);
