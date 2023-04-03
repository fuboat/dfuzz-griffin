create table t1 (x other);
insert into t1 values ('Chico');
insert into t1 values ('Harpo');
commit;
insert into t1 values ('Groucho');
commit;
