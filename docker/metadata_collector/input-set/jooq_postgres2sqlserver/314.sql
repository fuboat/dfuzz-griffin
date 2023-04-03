set schema fast_default;
create schema fast_default;
create table m (id oid);
insert into m values (cast(null as oid));
with id(id) as (select 1 union all select (id + 1) from id where id < 10) select * into has_volatile from (select id from id) id;
alter table has_volatile add col1 int;
alter table has_volatile add col2 int default 1;
alter table has_volatile add col3 datetimeoffset default current_timestamp;
alter table has_volatile add col4 int default cast((rand() * 10000) as int);
create table t (pk int not null, c_int int default 1, primary key (pk));
insert into t values (1), (2);
insert into t values (3), (4);
insert into t values (5), (6);
insert into t values (7), (8);
insert into t values (9), (10);
insert into t values (11), (12);
insert into t values (13), (14);
insert into t values (15), (16);
insert into t values (17), (18);
insert into t values (19), (20);
insert into t values (21), (22);
insert into t values (23), (24);
insert into t values (25), (26);
insert into t values (27), (28);
select pk, c_int, c_bpchar, c_text, c_date, c_timestamp, c_timestamp_null, c_array, c_small, c_small_null, c_big, c_num, c_time, c_interval, case when c_hugetext = replicate('abcdefg', 1000) then 1 when not (c_hugetext = replicate('abcdefg', 1000)) then 0 end c_hugetext_origdef, case when c_hugetext = replicate('poiuyt', 1000) then 1 when not (c_hugetext = replicate('poiuyt', 1000)) then 0 end c_hugetext_newdef from t order by pk;
drop table t;
create table t (pk int not null, primary key (pk));
insert into t values (1);
alter table t add c1 datetime2 default current_timestamp;
drop table t;
create table t (pk int not null, primary key (pk));
with a(a) as (select 1 union all select (a + 1) from a where a < 10) insert into t select * from (select a from a) a;
alter table t add c_bigint bigint not null default -1;
with a(a) as (select 11 union all select (a + 1) from a where a < 20) insert into t select b, (b - 10) from (select a from a) a (b);
alter table t add c_text text default 'hello';
with a(a) as (select 21 union all select (a + 1) from a where a < 30) insert into t select b, (b - 10), cast((b + 10) as text) from (select a from a) a (b);
select top 1 c_bigint, c_text from t where c_bigint = -1;
select top 1 c_bigint, c_text from t where c_text = 'hello';
select top 10 coalesce(c_bigint, pk), coalesce(c_text, cast(pk as text)) from t order by pk;
select sum(c_bigint), max(((c_text) collate C)), min(((c_text) collate C)) from t;
select top 10 * from t order by c_bigint, c_text, pk;
select top 10 * from t where c_bigint > -1 order by c_bigint, c_text, pk;
delete from t output * where pk between 10 and 20;
update t set c_text = (('"' + cast(c_text as varchar(max))) + '"') where pk < 10;
select * from t where c_text like '"%"' order by pk;
drop table t;
create table t (pk int not null, primary key (pk));
insert into t values (1), (2);
alter table t add c_int int not null default -1;
insert into t values (3), (4);
alter table t add c_text text default 'Hello';
insert into t values (5), (6);
insert into t values (7), (8);
select * from t order by pk;
create index i on t(c_int, c_text);
select c_text from t where c_int = -1;
with q(q) as (select 1 union all select (q + 1) from q where q < 20) select cast(1 as int) a, cast(2 as int) b into t1 from (select q from q) q;
alter table t1 add c text;
with x(x) as (select 1 union all select (x + 1) from x where x < 20) select a, stdevp(cast((select sum(1) from (select x from x) x) as float4)) over (partition by a, b, c order by b) z from t1;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, 3);
alter table t add x int not null default 4;
alter table t add y int not null default 5;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, 3);
alter table t add x int not null default 4;
alter table t add y int;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, 3);
alter table t add x int;
alter table t add y int not null default 5;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, 3);
alter table t add x int;
alter table t add y int;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, null);
alter table t add x int not null default 4;
alter table t add y int not null default 5;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, null);
alter table t add x int not null default 4;
alter table t add y int;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, null);
alter table t add x int;
alter table t add y int not null default 5;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table t (id int identity(1, 1) not null, a int, b int, c int, primary key (id));
insert into t (a, b, c) values (1, 2, null);
alter table t add x int;
alter table t add y int;
select * from t;
update t set y = 2;
select * from t;
drop table t;
create table leader (a int not null, b int, primary key (a));
create table follower (a int, b int, foreign key (a) references leader on delete cascade);
insert into leader values (1, 1), (2, 2);
alter table leader add c int;
alter table leader drop column c;
delete from leader;
create table vtype (a int);
insert into vtype values (1);
alter table vtype add b float default 0.2;
alter table vtype add c bit default 1;
select * from vtype;
select * from vtype;
create table vtype2 (a int);
insert into vtype2 values (1);
alter table vtype2 add b varchar(10) default 'xxx';
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('vtype2')
AND parent_column_id = columnproperty(object_id('vtype2'), 'b', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 'vtype2' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 'vtype2' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '''yyy''' + ' FOR ' + 'b'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 'vtype2' + ' ADD DEFAULT ' + '''yyy''' + ' FOR ' + 'b'
  EXECUTE sp_executesql @command
END
;
insert into vtype2 values (2);
select * from vtype2;
insert into t default values;
alter table t add a int default 1;
create index [t_a_idx] on t(a);
update t set a = null;
select * from t where a is null;
select * from t where a is null;
rollback;
select count(*) from pg_attribute where (attrelid = cast('ft1' as regclass) and (attmissingval is not null or atthasmissing = 1));
drop table vtype;
drop table vtype2;
drop table follower;
drop table leader;
drop table t1;
drop table m;
drop table has_volatile;
drop schema fast_default;
set schema public;
create table has_fast_default (f1 int);
insert into has_fast_default values (1);
alter table has_fast_default add f2 int default 42;
select * from has_fast_default;
