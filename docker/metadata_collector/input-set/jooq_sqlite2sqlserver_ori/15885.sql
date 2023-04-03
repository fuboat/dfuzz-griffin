create table t0 (a other, b other, c UNIQUE);
create unique index i0 on t0(b) where a = 1;
create trigger tr0 on t0 after delete as begin begin delete from t0; end; end;;
insert into t0 (a, b, c) values (0, 0, 9), (1, 1, 1);
select * from t0;
