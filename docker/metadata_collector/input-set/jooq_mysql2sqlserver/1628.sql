create table bug48024_b (b int not null, primary key (b)) engine InnoDB;
create table bug48024 (a int not null, b int not null, primary key (a)) engine InnoDB; create index [bug48024_b_idx] on bug48024(b);;
