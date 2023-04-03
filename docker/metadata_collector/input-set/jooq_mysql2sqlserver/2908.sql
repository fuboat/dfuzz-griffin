insert into t2_purge values (1, replicate('b', 766), replicate('c', 766), replicate('d', 766), replicate('e', 766), replicate('f', 766), replicate('g', 766), replicate('h', 766), replicate('i', 766), replicate('j', 766), replicate('k', 766), replicate('l', 766));
insert into t4_purge select * from t2_purge;
delete from t2_purge;
delete from t4_purge;
create table t12637786 (a int, v1 varchar(500), v2 varchar(500), v3 varchar(500), v4 varchar(500), v5 varchar(500), v6 varchar(500), v7 varchar(500), v8 varchar(500), v9 varchar(500), v10 varchar(500), v11 varchar(500), v12 varchar(500), v13 varchar(500), v14 varchar(500), v15 varchar(500), v16 varchar(500), v17 varchar(500), v18 varchar(500)) engine InnoDB row_format dynamic;
create index idx1 on t12637786(a, v1);
insert into t12637786 values (9, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r, @r);
update t12637786 set a = 1000;
delete from t12637786;
