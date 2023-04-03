create table t1 (g MULTIPOINT not null) engine InnoDB;
delete from t1;
create index [t1_g_idx] on t1(g);
