create table tt (ts timestamp, a int, b float, c smallint, d double, e tinyint, f bigint, g timestamp, h binary(10), i bool);;
insert into tt values (now + 1m , 1 , 1 , 1 , 1 ,  1 , 10, 150000000 , '11' , true );
select * from tt;
