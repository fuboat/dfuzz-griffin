create table nt (i int) engine MyISAM;
begin transaction;
insert into nt values (1);
save transaction insert_statement;
commit;
drop table nt;
