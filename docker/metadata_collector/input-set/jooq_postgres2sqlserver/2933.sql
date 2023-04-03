create table upd (id int identity(1, 1) not null, id2 int, primary key (id));
update upd set id2 = (id2 + 1);
delete from upd;
commit;
