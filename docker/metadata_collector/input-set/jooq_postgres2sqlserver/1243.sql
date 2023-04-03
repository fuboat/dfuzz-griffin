create table spc_hint (id int);
insert into spc_hint values (1);
select * from spc_hint;
insert into spc_hint values (2);
commit;
