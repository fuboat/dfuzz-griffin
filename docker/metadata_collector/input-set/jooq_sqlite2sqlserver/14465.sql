create table t1 (x TEXT);
insert into t1 values ('Chico');
insert into t1 values ('Harpo');
commit;
insert into t1 values ('Groucho');
commit;
