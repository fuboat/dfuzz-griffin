create table ins_copy (id int identity(1, 1) not null, id2 int, primary key (id));
insert into ins_copy values (default, 1);
commit;
