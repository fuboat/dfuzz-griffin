create table ins_trunc (id int identity(1, 1) not null, id2 int, primary key (id));
truncate table ins_trunc;
insert into ins_trunc (id, id2) values (default, 10000);
insert into ins_trunc (id, id2) values (default, 10000);
commit;
