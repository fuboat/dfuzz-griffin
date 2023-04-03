create table test_tab1 (a int not null, primary key (a));
create table test_tab2 (a int not null, primary key (a));
insert into test_tab2 values (1);
commit;
