create table t1 (c1 TEXT, c2 TEXT, c3 TEXT not null, c4 TEXT not null, primary key (c4, c3));
insert into t1 values (3, 0, 1, null);
insert into t1 values (0, 4, 1, null);
insert into t1 values (5, 6, 1, null);
insert into sqlite_stat1 values ('t1', 'sqlite_autoindex_t1_1', '18 18 6');
