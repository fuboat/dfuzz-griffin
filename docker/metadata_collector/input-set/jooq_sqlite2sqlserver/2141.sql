create table t0 (c0 TEXT, c1 TEXT);
create index i0 on t0(c1, (c1 + 1) desc);
insert into t0 (c0) values (1);
