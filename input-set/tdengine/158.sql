create table sr_stb (ts timestamp, c1 int, c2 bigint, c3 float, c4 double, c5 bool, c6 binary(10), c7 nchar(10)) tags(t1 int);
create table sr_tb1 using sr_stb tags( 1 );
insert into sr_tb1 values ( 1537146000000 , 1, 2, 3, 4, true, 'binay10', '涛思nchar10' );
