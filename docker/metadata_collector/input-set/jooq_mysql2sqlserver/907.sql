select replace('ab', null, 'b');
select replace('ab', 'a', null);
select replace('ab', null, null);
select replace('aaa', 'a', null);
create view v1 as select replace('ab', 'a', null);
select * from v1;
drop view v1;
