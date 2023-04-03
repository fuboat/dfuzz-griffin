create table t1 (a int not null, b other, primary key (a));
create table log (t other);
create trigger tr1 on t1 after delete as begin begin insert into log values (((cast(old.a as varchar(max)) + cast(old.b as varchar(max))) + cast((select count(*) from t1) as varchar(max)))); end; end;;
create trigger tr2 on t1 for delete as begin begin insert into log values (((cast(old.a as varchar(max)) + cast(old.b as varchar(max))) + cast((select count(*) from t1) as varchar(max)))); end; end;;
insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
insert into t1 values (3, 'three');
delete from t1 where a = 1;
select * from log order by rowid;
