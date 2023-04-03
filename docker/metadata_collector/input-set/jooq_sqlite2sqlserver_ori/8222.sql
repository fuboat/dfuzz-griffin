create table x (a other);
insert into x values (1);
insert into x values (2);
with y as (select row_number() over (win order by (select 1)) from x window win as (partition by a)) select * from y;
select 1 window win as (partition by fake_column);
