create table before_t1 (a int, count int, b int) engine Aria; create index [before_t1_b_idx] on before_t1(b);;
insert into before_t1 values (1, 1, 1);
select * from before_t1;
select * from before_t1;
drop table before_t1;
