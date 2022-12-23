select * from information_schema.ins_mnodes;
select * from information_schema.ins_dnodes;
create table db.stb (ts timestamp, c1 int, c2 binary(4)) tags(t1 int, t2 float, t3 binary(16)) comment "abd";
create table db.ctb using db.stb tags(101, 102, "103");
insert into db.ctb values(now, 1, "2");
select * from db.ctb;
