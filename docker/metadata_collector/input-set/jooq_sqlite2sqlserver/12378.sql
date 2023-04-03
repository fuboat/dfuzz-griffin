create table test (obj TEXT not null, t1 TEXT not null, t2 TEXT not null, primary key (obj, t1, t2));
insert into test values ('a', 10000, 11000);
select * from test;
insert into test values ('a', 9000, 10500);
select * from test;
insert into test values ('a', 10000, 12000);
