create table t1 (seq int not null, val text, primary key (seq));
insert into t1 values (1, '-9999e99'), (2, '-9998.000e+99'), (3, '-9999.0'), (4, '-1'), (5, '-9999e-20'), (6, '0'), (7, '1e-30'), (8, '1e-29'), (9, '1'), (10, '1.00000000000000001'), (11, '+1.00001'), (12, '99e+99');
create table t3 (seq int not null, val text, primary key (seq));
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union select (x + 1) from c where x < 10) insert into t3 (seq, val) select x, x from c;
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union select (x + 1) from c where x < 5) insert into t3 (seq, val) select (x + 10), (x * 1000) from c;
create table pow2 (x int not null, v text, primary key (x));
