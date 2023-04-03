create table foo (x other);
insert into foo values (1);
insert into foo values (2);
insert into foo values (3);
commit;
insert into foo values (4);
