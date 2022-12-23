create table lm_bi_tb0 (ts timestamp, speed bigint);
insert into lm_bi_tb0 values (now, -9223372036854770000);
select * from lm_bi_tb0;
insert into lm_bi_tb0 values (now+1a, -9223372036854770000);
select * from lm_bi_tb0;
insert into lm_bi_tb0 values (now+2a, 9223372036854770000);
select * from lm_bi_tb0 order by ts desc;
insert into lm_bi_tb0 values (now+3a, 9223372036854770000);
select * from lm_bi_tb0 order by ts desc;
