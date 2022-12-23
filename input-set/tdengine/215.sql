create table lm_dt_db.lm_dt_tb (ts timestamp, speed int);
insert into lm_dt_db.lm_dt_tb values (now, 1);
select * from lm_dt_db.lm_dt_tb;
describe lm_dt_db.lm_dt_tb;
drop table lm_dt_db.lm_dt_tb;
