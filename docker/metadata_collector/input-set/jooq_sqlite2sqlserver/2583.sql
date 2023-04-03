insert into p3 values (1, 'one');
insert into p3 values (2, 'two');
insert into c3 values (1);
insert into c3 values (2);
create unique index idx on t2(d, e);
insert into t2 values (1, 'one', 'one', 'one', 'one');
insert into t2 values (2, 'one', 'one', 'one', null);
create index t1c1 on t1(c1);
create unique index t1c1unique on t1(c2);
