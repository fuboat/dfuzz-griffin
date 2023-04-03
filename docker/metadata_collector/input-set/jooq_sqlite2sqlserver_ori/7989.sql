create table over (x other, y int);
insert into over values (1, 'a');
insert into over values (2, 'b');
insert into over values (3, 'c');
insert into over values (4, 'd');
insert into over values (5, 'e');
select sum(x) over w from over window w as (order by y);
select sum(alias.x) over w from over alias window w as (order by y);
select sum(x) alias from over;
