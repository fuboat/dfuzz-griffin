create table bug47621_sale (salesperson int not null, primary key (salesperson)) engine innodb;
create table bug47621_shirt (id smallint, owner int, foreign key (owner) references bug47621_sale (salesperson) on delete restrict) engine innodb;
insert into bug47621_sale values (9);
insert into bug47621_shirt values (1, 9);
create index idx on bug47621_sale(sales_acct_id);
drop table bug47621_sale;
