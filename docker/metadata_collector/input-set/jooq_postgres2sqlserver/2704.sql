create table person (id int not null, name text, age int, location point, primary key (id));
create global temporary table temp_table (id int not null, primary key (id));
create global temporary table temp_table_commit_delete (id int not null, primary key (id)) on commit delete rows;
create global temporary table temp_table_commit_drop (id int not null, primary key (id)) on commit drop;
