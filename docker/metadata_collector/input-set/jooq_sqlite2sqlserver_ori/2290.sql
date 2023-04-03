create table T1 (X real);
insert into T1 values (0.5);
insert into T1 values (5E1);
insert into T1 values (5E-3);
insert into T1 values (5E-2);
insert into T1 values (-5E-2);
insert into T1 values (-5.1E-2);
insert into T1 values (5E1);
select (x * 10) from T1 order by (x * 5);
