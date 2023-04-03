create table spc_abort (id int identity(1, 1) not null, id2 int, primary key (id));
truncate table spc_abort;
save transaction s;
rollback transaction s;
commit;
