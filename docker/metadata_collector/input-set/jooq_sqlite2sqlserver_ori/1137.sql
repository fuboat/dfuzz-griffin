create table t5 (a other, b other, c other, d other);
create index t5a on t5(a);
create index t5b on t5(b);
create table t6 (e other);
insert into t6 values (1);
insert into t5 values (1, 1, 1, 1), (2, 2, 2, 2);
select * from t5 where ((a = 1 or b = 2) and c in (select e from (select distinct e from t6) [alias_81858365] where e = 1));
