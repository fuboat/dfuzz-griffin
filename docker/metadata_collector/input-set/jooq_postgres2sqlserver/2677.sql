create table spc_nest (id int identity(1, 1) not null, id2 int, primary key (id));
truncate table spc_nest;
save transaction s;
save transaction s2;
rollback transaction s2;
save transaction s2;
begin if 1 = 0 select 1; end;;
rollback transaction s;
commit;
