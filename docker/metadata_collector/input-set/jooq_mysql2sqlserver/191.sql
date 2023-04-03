create table products (prd_id int identity(1, 1) not null, prd_name varchar(355) not null, prd_price decimal, cat_id int not null, primary key (prd_id), constraint fk_cat foreign key (cat_id) references categories (cat_id) on update cascade) engine innodb;
insert into categories values (1, 'drinks', 'drinks');
update categories set cat_description = 2 where cat_id = 1;
