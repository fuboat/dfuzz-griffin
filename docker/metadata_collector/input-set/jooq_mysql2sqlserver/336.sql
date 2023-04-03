create table t1 (a char(2) not null, b varchar(20) not null, primary key (a)) engine InnoDB; create index [t1_b_idx] on t1(b);;
create table t2 (a char(2) not null, b varchar(20) not null, primary key (a)) engine InnoDB; create index [t2_b_idx] on t2(b);;
insert into t1 values ('AB', 'MySQLAB'), ('JA', 'Sun Microsystems'), ('MS', 'Microsoft'), ('IB', 'IBM- Inc.'), ('GO', 'Google Inc.');
select * from t1;
select * from t2;
