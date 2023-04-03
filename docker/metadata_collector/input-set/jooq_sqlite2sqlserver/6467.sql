create table p1 (x TEXT, y UNIQUE);
create table c1 (u TEXT, v TEXT, foreign key (v) references p1 (y));
