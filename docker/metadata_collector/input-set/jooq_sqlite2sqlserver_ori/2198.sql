create table foo (x other);
insert into foo values (1);
insert into foo values (2);
select * from foo;
insert into foo values (3);
insert into foo values (4);
select * from foo;
