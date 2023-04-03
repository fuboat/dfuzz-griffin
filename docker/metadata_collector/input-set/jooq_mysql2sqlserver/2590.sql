select @@global.myisam_stats_method;
select @@session.myisam_stats_method;
create table t1 (a char(3), b char(4), c char(5), d char(6)); create index [t1_a_b_c_d_idx] on t1(a, b, c, d);;
insert into t1 values ('bcd', 'def1', null, 'zz');
insert into t1 values ('bcd', 'def2', null, 'zz');
insert into t1 values ('bce', 'def1', 'yuu', null);
insert into t1 values ('bce', 'def2', null, 'quux');
delete from t1;
drop table t1;
