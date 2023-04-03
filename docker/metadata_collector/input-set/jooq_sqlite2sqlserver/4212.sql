create table r (x TEXT);
insert into r values ('ABCDEFGHIJK');
create index r1 on r(x);
select rootpage from sqlite_master where name = 'r1';
