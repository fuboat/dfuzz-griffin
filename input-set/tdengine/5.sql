create table db.stb (ts timestamp, i int) tags (t int);
create table db.ctb using db.stb tags (1);
create table db.ntb (ts timestamp, i int);
insert into db.ctb values (now, 1);;
insert into db.ntb values (now, 1);;
select * from db.stb;
select * from db.ctb;
select * from db.ntb;
GRANT all ON d2.* to sysinfo0;;
