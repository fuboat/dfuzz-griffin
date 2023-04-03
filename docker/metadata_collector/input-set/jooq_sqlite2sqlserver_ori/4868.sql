create table v (b other, d other, e other);
create table u (a other, b other, c other);
insert into [sqlite_stat1] values ('u', 'uab', '40000 400 1');
insert into [sqlite_stat1] values ('v', 'vbde', '40000 400 1 1');
insert into [sqlite_stat1] values ('v', 've', '40000 21');
create index uab on u(a, b);
create index ve on v(e);
create index vbde on v(b, d, e);
begin try drop table sqlite_stat4 end try begin catch if error_number() != 3701 throw; end catch;
