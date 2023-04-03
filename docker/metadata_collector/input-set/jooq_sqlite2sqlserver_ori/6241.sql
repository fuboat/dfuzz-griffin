create table x1 (a int not null, b other, c other, primary key (a));
insert into x1 values (1, 1, 1);
insert into x1 values (2, 2, 2);
insert into x1 values (3, 3, 3);
insert into x1 values (4, 4, 4);
insert into x1 values (5, 5, 5);
create table map (o other, t other);
insert into map values (3, 30), (4, 40), (1, 10);
select * from x1 order by a;
