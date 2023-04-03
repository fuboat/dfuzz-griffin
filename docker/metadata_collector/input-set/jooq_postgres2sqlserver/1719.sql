create schema addr_nsp;
create table addr_nsp.gentable (a int identity(1, 1) not null, b text default 'hello', primary key (a), constraint a_chk check (a > 0));
create view addr_nsp.genview as select * from addr_nsp.gentable;
create type addr_nsp.genenum as enum ('one', 'two');
create type addr_nsp.gendomain from int constraint domconstr check (value > 0);
drop schema addr_nsp cascade;
