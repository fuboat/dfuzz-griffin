create table t1 (a int not null, b varbinary(max), primary key (a));
commit;
create index i1 on t1(b);
