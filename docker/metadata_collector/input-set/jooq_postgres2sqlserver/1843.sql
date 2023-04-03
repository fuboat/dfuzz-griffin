with i(i) as (select 1 union all select (i + 1) from i where i < 10000) insert into parallel_vacuum_table select i from (select i from i) i;
create index regular_sized_index on parallel_vacuum_table(a);
create index typically_sized_index on parallel_vacuum_table(a);
create index vacuum_in_leader_small_index on parallel_vacuum_table(1);
with i(i) as (select 1 union all select (i + 1) from i where i < 10000) insert into parallel_vacuum_table select i from (select i from i) i;
