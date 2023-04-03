create index ptif_test01_index on ptif_test01(a);
create index ptif_test11_index on ptif_test11(a);
create index ptif_test2_index on ptif_test2(a);
create index ptif_test3_index on ptif_test3(a);
drop table ptif_test;
create table ptif_normal_table (a int);
drop table ptif_normal_table;
create view ptif_test_view as select 1;
drop view ptif_test_view;
