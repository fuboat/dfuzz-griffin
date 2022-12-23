create table ca_rt_tb0 (ts timestamp, speed bool);
insert into ca_rt_tb0 values (now, 1);
select * from ca_rt_tb0;
reset query cache;
create table ca_rt_tb0 (ts timestamp, speed int);
insert into ca_rt_tb0 values (now, 1);
select * from ca_rt_tb0;
