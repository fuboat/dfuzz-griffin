create dnode localhost port 7200;
create dnode localhost port 7300;
select * from information_schema.ins_dnodes;
drop dnode 3;
create dnode localhost port 7300;
select * from information_schema.ins_dnodes;
select * from information_schema.ins_dnodes;
create mnode on dnode 4;
select * from information_schema.ins_mnodes;
