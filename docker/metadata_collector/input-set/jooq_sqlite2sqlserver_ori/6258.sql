create table tbl1 (a int not null, b other, primary key (a));
create table tbl2 (a int not null, b other, primary key (a));
create table tbl3 (a int not null, b other, primary key (a));
with ss(ii) as (select 1 union all select (ii + 1) from ss where ii < 100) insert into tbl1 select ii, ('1.' + cast(ii as varchar(max))) from ss;
with ss(ii) as (select 1 union all select (ii + 1) from ss where ii < 100) insert into tbl2 select ii, ('2.' + cast(ii as varchar(max))) from ss;
with ss(ii) as (select 1 union all select (ii + 1) from ss where ii < 100) insert into tbl3 select ii, ('3.' + cast(ii as varchar(max))) from ss;
select * from [temp].sqlite_master where (name = 'uu' and sql = 'CREATE VIRTUAL TABLE uu USING unionvtab(
    "VALUES(NULL,''tbl2'', 26, 74), (NULL,''tbl3'', 75, 100), (NULL,''tbl1'', 1, 25)"
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'uu' and sql = 'CREATE VIRTUAL TABLE uu USING unionvtab(
    "VALUES(NULL,''tbl2'', 26, 74), (NULL,''tbl3'', 75, 100), (NULL,''tbl1'', 1, 25)"
  )') order by rowid;
select * from (values (cast(null as bit), 'tbl2', 26, 74), (cast(null as bit), 'tbl3', 75, 100), (cast(null as bit), 'tbl1', 1, 25)) [v] ([c1], [c2], [c3], [c4]) order by 3;
create table s1 (k int not null, v other, primary key (k));
create table l1 (k int not null, v other, primary key (k));
select * from [temp].sqlite_master where (name = 'sl' and sql = 'CREATE VIRTUAL TABLE sl USING unionvtab(
    "SELECT NULL, ''l1'', 0, 9223372036854775807
     UNION ALL
     SELECT NULL, ''s1'', -9223372036854775808, -1"
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'sl' and sql = 'CREATE VIRTUAL TABLE sl USING unionvtab(
    "SELECT NULL, ''l1'', 0, 9223372036854775807
     UNION ALL
     SELECT NULL, ''s1'', -9223372036854775808, -1"
  )') order by rowid;
select * from (select null, 'l1', 0, 9223372036854775807 union all select null, 's1', -9223372036854775808, -1) [alias_62395679] order by 3;
create table c0 (one other, two int not null, primary key (two));
create table c1 (one other, two int not null, primary key (two));
create table c2 (one other, two int not null, primary key (two));
create table c3 (one other, two int not null, primary key (two));
create table c4 (one other, two int not null, primary key (two));
create table c5 (one other, two int not null, primary key (two));
create table c6 (one other, two int not null, primary key (two));
create table c7 (one other, two int not null, primary key (two));
create table c8 (one other, two int not null, primary key (two));
create table c9 (one other, two int not null, primary key (two));
insert into c0 values ('zero', 0);
insert into c1 values ('one', 1);
insert into c2 values ('two', 2);
insert into c3 values ('three', 3);
insert into c4 values ('four', 4);
insert into c5 values ('five', 5);
insert into c6 values ('six', 6);
insert into c7 values ('seven', 7);
insert into c8 values ('eight', 8);
insert into c9 values ('nine', 9);
select * from [temp].sqlite_master where (name = 'cc' and sql = 'CREATE VIRTUAL TABLE cc USING unionvtab([
    SELECT ''main'', ''c9'', 9, 9 UNION ALL
    SELECT ''main'', ''c8'', 8, 8 UNION ALL
    SELECT ''main'', ''c7'', 7, 7 UNION ALL
    SELECT ''main'', ''c6'', 6, 6 UNION ALL
    SELECT ''main'', ''c5'', 5, 5 UNION ALL
    SELECT ''main'', ''c4'', 4, 4 UNION ALL
    SELECT ''main'', ''c3'', 3, 3 UNION ALL
    SELECT ''main'', ''c2'', 2, 2 UNION ALL
    SELECT ''main'', ''c1'', 1, 1 UNION ALL
    SELECT ''main'', ''c0'', 0, 0
  ])') order by rowid;
select * from [temp].sqlite_master where (name = 'cc' and sql = 'CREATE VIRTUAL TABLE cc USING unionvtab([
    SELECT ''main'', ''c9'', 9, 9 UNION ALL
    SELECT ''main'', ''c8'', 8, 8 UNION ALL
    SELECT ''main'', ''c7'', 7, 7 UNION ALL
    SELECT ''main'', ''c6'', 6, 6 UNION ALL
    SELECT ''main'', ''c5'', 5, 5 UNION ALL
    SELECT ''main'', ''c4'', 4, 4 UNION ALL
    SELECT ''main'', ''c3'', 3, 3 UNION ALL
    SELECT ''main'', ''c2'', 2, 2 UNION ALL
    SELECT ''main'', ''c1'', 1, 1 UNION ALL
    SELECT ''main'', ''c0'', 0, 0
  ])') order by rowid;
select * from (select 'main', 'c9', 9, 9 union all select 'main', 'c8', 8, 8 union all select 'main', 'c7', 7, 7 union all select 'main', 'c6', 6, 6 union all select 'main', 'c5', 5, 5 union all select 'main', 'c4', 4, 4 union all select 'main', 'c3', 3, 3 union all select 'main', 'c2', 2, 2 union all select 'main', 'c1', 1, 1 union all select 'main', 'c0', 0, 0) [alias_99351447] order by 3;
