create table tab1 (t1_id int not null, t1_desc other, primary key (t1_id));
insert into tab1 values (1, 'rec 1 tab 1');
create table tab2 (t2_id int not null, t2_id_t1 other, t2_desc other, primary key (t2_id));
insert into tab2 values (1, 1, 'rec 1 tab 2');
create table tab3 (t3_id int not null, t3_id_t2 other, t3_desc other, primary key (t3_id));
insert into tab3 values (1, 1, 'aa');
