create table test_00681 (x Int32, codectest Int32) engine = MergeTree order by x;
alter table test_00681 add projection x (select * order by codectest);
insert into test_00681 values (1, 2);
select * from merge('', 'test_00681');
