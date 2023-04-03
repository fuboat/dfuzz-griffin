insert into bug13510739 values (1), (2), (3), (4);
delete from bug13510739 where c = 2;
drop table bug13510739;
