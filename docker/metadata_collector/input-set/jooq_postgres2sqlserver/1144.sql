create table idx_hint (c int not null, primary key (c));
save transaction q;
insert into idx_hint values (1);
rollback transaction q;
insert into idx_hint values (1);
insert into idx_hint values (2);
commit;
