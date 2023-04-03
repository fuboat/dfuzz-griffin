create table t1_MyISAM (a int, count int, b int) engine MyISAM; create index [t1_MyISAM_b_idx] on t1_MyISAM(b);;
insert into t1_MyISAM values (1, 1, 1);
create table t1_InnoDB (a int, count int, b int) engine InnoDB; create index [t1_InnoDB_b_idx] on t1_InnoDB(b);;
insert into t1_InnoDB values (1, 1, 1);
select * into t3 from t1_MyISAM;
select * into t4 from t1_InnoDB;
