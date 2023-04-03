select distinct idx from sqlite_stat1 order by 1;
select distinct tbl from sqlite_stat1 order by 1;
update sqlite_master set sql = 'nonsense' where name = 'sqlite_stat1';
