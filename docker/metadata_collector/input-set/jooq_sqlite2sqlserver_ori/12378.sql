create table test (obj other not null, t1 other not null, t2 other not null, primary key (obj, t1, t2));
insert into test values ('a', 10000, 11000);
select * from test;
insert into test values ('a', 9000, 10500);
select * from test;
insert into test values ('a', 10000, 12000);
