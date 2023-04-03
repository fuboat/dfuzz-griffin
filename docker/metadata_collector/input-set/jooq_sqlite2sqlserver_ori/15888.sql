create table t1 (a other, b other, c other, d other);
create trigger v2ins on v2 instead of insert as begin begin insert into t1 (a, b, c, d) values (new.a, new.b, new.c, new.d); end; end;;
insert into v2 (a, d) values (11, 14);
select * from t1;
