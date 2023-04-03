create table def (d other, e other, f other);
select * from sqlite_master;
rollback;
select * from def;
select * from sqlite_master;
