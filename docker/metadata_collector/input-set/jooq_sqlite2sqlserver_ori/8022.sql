create table over (following other, preceding window);
insert into over values (1, 'a');
insert into over values (2, 'b');
insert into over values (3, 'c');
insert into over values (4, 'd');
insert into over values (5, 'e');
select sum(following) over current from over window current as (order by preceding);
select sum(filter.following) over current from over filter window current as (order by preceding);
