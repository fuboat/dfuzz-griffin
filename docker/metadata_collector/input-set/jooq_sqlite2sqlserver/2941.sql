create view t1(a) as select 1;
create trigger t1r1 on t1 instead of insert as begin begin select 2; end; end;;
