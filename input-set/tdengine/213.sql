create table db.st1 (ts timestamp, i int) tags (j int);
create table db.st2 (ts timestamp, i int, j int) tags (t1 int, t2 int, t3 int);
select * from information_schema.ins_stables where db_name = 'db';
create table db.ct1 using db.st1 tags(1) db.ct2 using db.st1 tags(2);;
select * from information_schema.ins_tables where db_name = 'db';
create table db.ct3 using db.st2 tags(1, 1, 1) db.ct4 using db.st2 tags(2, 2, 2);;
select * from information_schema.ins_tables where db_name = 'db';
create table db.ct5 using db.st1 tags(3) db.ct6 using db.st2 tags(3, 3, 3);;
select * from information_schema.ins_tables where db_name = 'db';
