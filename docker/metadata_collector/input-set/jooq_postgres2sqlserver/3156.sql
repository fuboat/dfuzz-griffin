create table dummy_seclabel_tbl1 (a int, b text);
create table dummy_seclabel_tbl2 (x int, y text);
create view dummy_seclabel_view1 as select * from dummy_seclabel_tbl2;
create function dummy_seclabel_four() returns int as begin  return (select 4); end;;
create type dummy_seclabel_domain from text;
create schema dummy_seclabel_test;
select objtype, objname, provider, label from pg_seclabels order by objtype, objname;
drop view dummy_seclabel_view1;
