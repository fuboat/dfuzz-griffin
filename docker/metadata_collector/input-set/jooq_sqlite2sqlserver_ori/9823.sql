create table w (a other);
create table x (a other);
create table y (a other);
create table z (a other);
insert into x (a) values (5);
insert into y (a) values (10);
create trigger t on w after insert as begin begin insert into z select (select (x.a + y.a) from y) from x; end; end;;
insert into w values ('incorrect');
select * from z;
