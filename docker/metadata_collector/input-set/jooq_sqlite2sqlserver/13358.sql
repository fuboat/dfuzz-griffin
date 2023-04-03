create table t1 (num int);
insert into t1 values (2);
insert into t1 values (1);
insert into t1 values (3);
insert into t1 values (4);
select string_agg(cast(num as varchar(max)), ',') from (select top 9223372036854775807 num from t1 order by num desc) [alias_8247831];
select string_agg(cast(num as varchar(max)), ',') from (select top 9223372036854775807 num from t1 order by num) [alias_18615514];
select string_agg(cast(num as varchar(max)), ',') from (select num from t1) [alias_28376757];
select string_agg(cast(num as varchar(max)), ',') from (select top 9223372036854775807 num from t1 order by rowid desc) [alias_10121096];
