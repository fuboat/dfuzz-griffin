create table bug45357 (a int, b int) engine innodb; create index [bug45357_b_idx] on bug45357(b);;
insert into bug45357 values (25170, 6122);
update bug45357 set a = 1 where b = 30131;
delete from bug45357 where b < 20996;
delete from bug45357 where b < 7001;
drop table bug45357;
