create table iportaltest (i int, d float4, p polygon);
insert into iportaltest (i, d, p) values (1, 3.567, cast('(3.0,1.0),(4.0,2.0)' as polygon));
insert into iportaltest (i, d, p) values (2, 89.05, cast('(4.0,2.0),(3.0,1.0)' as polygon));
