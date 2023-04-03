create table char128_utf8 (i1 int not null, c char(128) character set utf8 not null, i2 int not null);
insert into char128_utf8 values (1, [123], 1);
select * from char128_utf8;
select * from char128_utf8;
drop table char128_utf8;
