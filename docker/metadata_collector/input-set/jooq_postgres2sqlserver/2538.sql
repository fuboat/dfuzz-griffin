create table deptest (f1 int identity(1, 1) not null, f2 text, primary key (f1));
drop table deptest;
select case when typowner = relowner then 1 when not (typowner = relowner) then 0 end from pg_type join pg_class c on typrelid = c.oid where typname = 'deptest_t';
select case when typowner = relowner then 1 when not (typowner = relowner) then 0 end from pg_type join pg_class c on typrelid = c.oid where typname = 'deptest_t';
