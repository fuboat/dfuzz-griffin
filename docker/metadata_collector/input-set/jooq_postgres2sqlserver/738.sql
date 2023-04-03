create table colors (key int not null, color text, is_active bit, primary key (key));
insert into colors (key, color, is_active) values (1, 'Red', 0);
insert into colors (key, color, is_active) values (2, 'Green', 0);
insert into colors (key, color, is_active) values (3, 'Blue', 0);
drop table colors;
