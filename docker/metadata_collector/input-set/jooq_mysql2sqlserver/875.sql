select current_timestamp;
create table t2 (pk int not null, f char(255) character set ucs2, primary key (pk)) engine InnoDB; create index [t2_f_idx] on t2(f);;
insert into t2 values (1, 'against'), (2, 'q');
