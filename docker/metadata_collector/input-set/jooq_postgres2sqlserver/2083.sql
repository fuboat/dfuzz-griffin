create table twophase (id int identity(1, 1) not null, primary key (id));
insert into twophase values (default);
truncate table twophase;
insert into twophase values (default);
