create table spc_commit (id int identity(1, 1) not null, id2 int, primary key (id));
truncate table spc_commit;
save transaction s;
begin if 1 = 0 select 1; end;;
commit;
