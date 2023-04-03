create table v0 (c1 other, c2 other, c3 other);
create index v3 on v0(c1, c2, c3);
insert into sqlite_stat1 values ('v0', 'v3', '648 324 81');
insert into v0 values (1, 10, 'b'), (1, 10, 'd'), (1, 10, null), (2, 10, 'a'), (2, 10, null), (1, 10, 'c'), (2, 10, 'b'), (1, 10, 'a'), (1, 10, null), (2, 10, null), (2, 10, 'd'), (2, 10, 'c');
select c1, c2, coalesce(c3, 'NULL') from v0 where c2 = 10 order by c1, iif(c3 is not null, 0, 1), c3;
