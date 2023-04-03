create table t0 (c0 other, c1 other);
create index i0 on t0(c1, (c1 + 1) desc);
insert into t0 (c0) values (1);
