create table t0 (a TEXT);
create table t2 (a TEXT, b TEXT, c TEXT);
create table d1 (a TEXT, b TEXT, c TEXT);
insert into d1 values (1, 2, 3);
insert into d1 values ('a', 'b', 'c');
insert into d1 values (null, 'x', 123.456);
insert into d1 values (0x6869, 123456789, -12345);
