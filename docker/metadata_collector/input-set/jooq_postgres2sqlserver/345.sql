create table seclabel_tbl1 (a int, b text);
create table seclabel_tbl2 (x int, y text);
create view seclabel_view1 as select * from seclabel_tbl2;
create function seclabel_four() returns int as begin  return (select 4); end;;
create type seclabel_domain from text;
drop type seclabel_domain;
drop view seclabel_view1;
drop table seclabel_tbl1;
drop table seclabel_tbl2;
