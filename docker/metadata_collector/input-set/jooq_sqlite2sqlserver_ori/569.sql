create table t1 (a other);
create table t2 (b other);
insert into t1 values ('x');
insert into t2 values (1);
select (select t2.b from (select t2.b c from t1) [alias_2213228] group by t2.b having t2.b = 1) from t2 group by 'constant_string';
select (select c from (select t2.b c from t1) [alias_2213228] group by c having t2.b = 1) from t2 group by 'constant_string';
update t2 set b = 0;
