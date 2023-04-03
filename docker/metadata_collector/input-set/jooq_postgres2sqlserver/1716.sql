create table trunc_ins (id int identity(1, 1) not null, primary key (id));
insert into trunc_ins values (default);
truncate table trunc_ins;
insert into trunc_ins values (default);
commit;
