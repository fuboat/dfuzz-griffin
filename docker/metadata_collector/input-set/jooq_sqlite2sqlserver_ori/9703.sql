create table t2 (a other, b other);
save transaction tr;
select count(*) from t2;
rollback transaction tr;
begin if 1 = 0 select 1; end;;
select count(*) from t2;
