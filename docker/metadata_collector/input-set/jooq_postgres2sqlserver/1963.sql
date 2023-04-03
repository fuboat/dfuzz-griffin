create table delete_test (id int identity(1, 1) not null, a int, b text, primary key (id));
insert into delete_test (a) values (10);
insert into delete_test (a, b) values (50, replicate('x', 10000));
insert into delete_test (a) values (100);
with dt as (select * from delete_test) delete from dt where dt.a > 75;
select id, a, len(b) from delete_test;
delete from delete_test where a > 25;
select id, a, len(b) from delete_test;
drop table delete_test;
