create table tmp (id bigint not null, primary key (id));
insert into tmp values (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
insert into tmp select (10 + id) from tmp;
insert into tmp select (20 + id) from tmp;
insert into tmp select (40 + id) from tmp;
insert into tmp select (80 + id) from tmp;
drop table tmp;
