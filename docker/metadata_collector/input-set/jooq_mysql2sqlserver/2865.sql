create table t2 (t2_id int not null, t1_id int, t2_val int, primary key (t2_id)); create index [t2_t1_id_idx] on t2(t1_id);;
create table [is] (t1_id int not null, t1_val varchar(10), primary key (t1_id));
create table [ab`c] (t1_id int not null, t1_val varchar(10), primary key (t1_id));
drop schema test2;
drop table [is];
drop table [ab`c];
