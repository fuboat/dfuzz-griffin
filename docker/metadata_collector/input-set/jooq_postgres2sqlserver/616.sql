create table trunc_copy (id int identity(1, 1) not null, id2 int, primary key (id));
truncate table trunc_copy;
commit;
