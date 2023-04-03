create table x1 (a int not null, b DOTS, primary key (a));
commit;
select * from x1 where a = 15;
insert into x1 values (1, 'abc');
select * from x1 where a = 1;
select * from x1 where a = -10;
select * from x1 where a in (1, -10);
