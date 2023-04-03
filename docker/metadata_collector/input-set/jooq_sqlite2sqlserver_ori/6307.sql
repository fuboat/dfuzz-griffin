create table t1_a (a other, b other);
create view t1 as select a, b from t1_a;
insert into t1_a values ('x', 'y');
create table log (op other, r other, a other, b other);
create trigger tr1 on t1 instead of insert as begin begin insert into log values ('insert', new.rowid, new.a, new.b); end; end;;
create trigger tr2 on t1 instead of update as begin begin insert into log values ('update', new.rowid, new.a, new.b); end; end;;
select * from log;
