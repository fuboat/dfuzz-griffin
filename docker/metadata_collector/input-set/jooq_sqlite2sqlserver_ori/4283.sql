select coalesce(cast('12:34:56.43' as time), 'NULL');
select coalesce(cast('now' as date), 'NULL');
select coalesce(cast(null as time), 'NULL');
select coalesce(cast(null as date), 'NULL');
select coalesce(cast('01:02:03' as date), 'NULL');
create table t1 (x other);
insert into t1 values (1.1);
