create table jjj (x other);
select (select 'mmm' union select distinct max(name) order by 1) from sqlite_master;
create table nnn (x other);
