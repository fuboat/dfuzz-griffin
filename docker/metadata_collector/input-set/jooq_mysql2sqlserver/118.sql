create table t1 (id int identity(1, 1) not null, k int, c char(1), primary key (id), unique (k)) engine InnoDB;
drop table t1;
create table t1 (id int identity(1, 1) not null, k int, c char(1), primary key (id), unique (k)) engine InnoDB;
drop table t1;
create table t1 (id int identity(1, 1) not null, k int, c char(1), primary key (id), unique (k)) engine InnoDB;
[ The ON DUPLICATE KEY IGNORE/UPDATE clause cannot be emulated when inserting into non-updatable tables : t1 ];
[ The ON DUPLICATE KEY IGNORE/UPDATE clause cannot be emulated when inserting into non-updatable tables : t1 ];
select * from t1 order by k;
[ The ON DUPLICATE KEY IGNORE/UPDATE clause cannot be emulated when inserting into non-updatable tables : t1 ];
