with i(i) as (select 1 union all select (i + 1) from i where i < 20) select i id into smalltbl from (select i from i) i;
drop table smalltbl;
with i(i) as (select 1 union all select (i + 1) from i where i < 20) select i id into smalltbl from (select i from i) i;
drop table smalltbl;
with i(i) as (select 1 union all select (i + 1) from i where i < 20) select i id into smalltbl from (select i from i) i;
drop table smalltbl;
