create table test1 (id int not null, a other, primary key (id));
create table test2 (id int, b other);
create view test as select test1.id id, a a, b b from test1 join test2 on test2.id = test1.id;
create trigger I_test on test instead of insert as begin begin insert into test1 (id, a) values (NEW.id, NEW.a); insert into test2 (id, b) values (NEW.id, NEW.b); end; end;;
insert into test values (1, 2, 3);
select * from test1;
select * from test2;
