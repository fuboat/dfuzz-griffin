create table lm_bn_tb0 (ts timestamp, speed binary(5));
insert into lm_bn_tb0 values (now, );
insert into lm_bn_tb0 values (now+1a, '1234');
select speed from lm_bn_tb0 order by ts desc;
insert into lm_bn_tb0 values (now+2a, '23456');
select speed from lm_bn_tb0 order by ts desc;
insert into lm_bn_tb0 values (now+3a, '345678');
insert into lm_bn_tb0 values (now+3a, '34567');
select speed from lm_bn_tb0 order by ts desc;
