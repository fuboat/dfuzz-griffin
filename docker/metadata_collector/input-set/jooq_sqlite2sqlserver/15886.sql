create table t1 (a int not null, b float, primary key (a));
create trigger x on t1 after update as begin begin select sum(b) over (order by (select b from t1 x where b in (t1.a, 127, t1.b) group by b)) from t1 group by a; end; end;;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'x') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'x') order by rowid;
insert into t1 (b) values ('Y'), ('X'), ('Z');
