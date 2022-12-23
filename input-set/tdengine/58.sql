create dnode localhost port 7200;
create dnode localhost port 7300;
create dnode localhost port 7400;
select * from information_schema.ins_dnodes;
split vgroup 2;
