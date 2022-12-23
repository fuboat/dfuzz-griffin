create dnode localhost port 7200;
create dnode localhost port 7300;
select * from information_schema.ins_dnodes;
select * from information_schema.ins_dnodes;
select * from information_schema.ins_dnodes;
create table d1.st (ts timestamp, i int) tags (j int);
create table d1.c1 using st tags(1);
show d1.tables;
split vgroup 2;
