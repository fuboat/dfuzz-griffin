create table x1 (x other);
insert into x1 values ('Charles');
insert into x1 values ('James');
insert into x1 values ('Mary');
select * from x1;
insert into x1 values ('William');
insert into x1 values ('Anne');
rollback;
