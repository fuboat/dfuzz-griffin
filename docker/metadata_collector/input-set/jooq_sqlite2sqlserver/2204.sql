create table t1 (x int not null, y text, primary key (x));
save transaction one;
select count(*) from t1;
rollback transaction one;
save transaction twoB;
rollback transaction twoB;
begin if 1 = 0 select 1; end;;
commit;
