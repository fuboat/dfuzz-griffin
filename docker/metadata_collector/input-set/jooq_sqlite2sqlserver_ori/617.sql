create table a (b text);
insert into a values (0), (4), (9);
create table c (d NUM);
create view f(g, h) as select b, 0 from a union select d, d from c;
select case when g = g then 1 when not (g = g) then 0 end from f group by h;
