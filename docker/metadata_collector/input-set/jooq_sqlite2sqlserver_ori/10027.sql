create table t1 (a other, b int);
insert into t1 (a, b) values (1, 2), (3, 3), (4, 5);
create unique index i1 on t1(b, b, a, a, a, a, a, b, a);
begin try drop table sqlite_stat4 end try begin catch if error_number() != 3701 throw; end catch;
insert into sqlite_stat1 values ('t1', 'i1', '30 30 30 2 2 2 2 2 2 2');
select distinct a from t1 where (a = b and a = 3 and b in (1, 3, 2, 4) and b >= 0 and a <= 10);
