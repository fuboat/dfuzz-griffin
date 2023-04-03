create table p1 (x other, y UNIQUE);
create table c1 (u other, v other, foreign key (v) references p1 (y));
