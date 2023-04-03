create table t1 (a int, b int not null, primary key (b));
create table log (x other);
create trigger t1r1 on t1 for insert as begin begin insert into log values (new.b); end; end;;
insert into t1 values (null, 5);
insert into t1 select b, a from t1 order by b;
select rowid, * from t1;
select rowid, * from log;
