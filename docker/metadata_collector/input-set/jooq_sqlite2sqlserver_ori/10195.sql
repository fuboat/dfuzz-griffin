create table t1 (a other, b other);
create table t2 (x other, y other);
insert into t1 values ('a', 'b');
select min(b), (select x from t2 where a = 2 group by y having 0 <> 0) from t1;
select case when exists (select * from (select * from (select 1) [alias_117828109] where Col0 = 1 group by [alias_117828109].[1]) [alias_8084322] where 0 <> 0) then 1 else 0 end from (select 1 Col0) [alias_36595971] group by case when exists (select * from (select * from (select 1) [alias_117828109] where Col0 = 1 group by [alias_117828109].[1]) [alias_8084322] where 0 <> 0) then 1 else 0 end;
