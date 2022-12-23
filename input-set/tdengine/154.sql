create table scd_stb (ts timestamp, c1 int) tags(t1 int);
create table scd_tb using scd_stb tags( 1 );
insert into scd_tb values ('2018-09-17 09:00:00.000', 0);
insert into scd_tb values ('2018-09-17 09:00:00.010', 1);
insert into scd_tb values ('2018-09-17 09:00:00.020', 2);
insert into scd_tb values ('2018-09-17 09:00:00.030', 3);
insert into scd_tb values ('2018-09-17 09:00:04.000', 4);
insert into scd_tb values ('2018-09-17 09:00:04.010', 5);
select _wstart, count(*), t1 from scd_stb partition by t1 interval(1s) order by _wstart;
