select *, '/' from (select null val from (select 1 union all select 'missing' from (select 1) [alias_117828109]) [alias_86366833]) a left outer join (select 1) [alias_117828109] on a.val is null;
create table t1 (a int);
insert into t1 (a) values (1);
create table t2 (b int);
select * from (select 3 c from t1) t3 left outer join t2 on c is null;
