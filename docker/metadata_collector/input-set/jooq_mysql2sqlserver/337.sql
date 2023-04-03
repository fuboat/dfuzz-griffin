create table t1 (id1 int identity(1, 1) not null, t char(12), primary key (id1)) engine InnoDB;
create table t2 (id2 int not null, t char(12)) engine InnoDB;
create table t3 (id3 int not null, t char(12)) engine InnoDB; create index [t3_id3_idx] on t3(id3);;
select count(*) from t1 where id1 > 90;
select count(*) from t2 where id2 > 90;
select count(*) from t3 where id3 > 90;
