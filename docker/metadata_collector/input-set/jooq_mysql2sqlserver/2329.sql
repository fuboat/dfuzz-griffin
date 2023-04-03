create table t (a int) engine InnoDB;
create table ibd4 (a int, unique (a)) engine InnoDB;
create table ibd4f (a int, unique (a)) engine InnoDB;
create table ibd5 (a int, b int, unique (a), unique (b)) engine InnoDB;
