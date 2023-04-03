create table t1 (x int not null, y other, primary key (x));
create unique index t1y on t1(y);
insert into t1 values (111, 'AAA'), (222, 'BBB'), (333, 'CCC');
create table t2 (z other);
insert into t2 values ('BBB'), ('AAA');
