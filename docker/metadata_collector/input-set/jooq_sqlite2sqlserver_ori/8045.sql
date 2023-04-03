create table over (x other, over other);
create table window (x other, window other);
insert into over values (1, 2), (3, 4), (5, 6);
insert into window values (1, 2), (3, 4), (5, 6);
select sum(x) over FROM over;
select sum(x) over over from over window over as ();
select sum(over) over over over from over over window over as (order by over);
select sum(over) over over over from over over window over as (order by over);
