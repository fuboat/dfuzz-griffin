create table person (pid int);
insert into person values (1), (10), (10);
select distinct pid from person where pid = 10;
