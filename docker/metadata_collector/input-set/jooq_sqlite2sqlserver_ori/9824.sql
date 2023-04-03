create table w (a other);
create table x (b other);
create table y (a other);
create table z (a other);
insert into x (b) values (5);
insert into y (a) values (10);
create trigger t on w after insert as begin begin insert into z select (select (x.b + y.a) from y) from x; end; end;;
insert into w values ('assert');
select * from z;
