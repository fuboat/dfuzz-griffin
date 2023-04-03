create table def (d TEXT, e TEXT, f TEXT);
select * from sqlite_master;
rollback;
select * from def;
select * from sqlite_master;
