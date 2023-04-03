create table t1 (a int not null, b text, primary key (a), foreign key (b) references t2);
create table t2 (x text not null, y int, primary key (x));
create table t3 (w text, z int, foreign key (z) references t1);
insert into t2 values ('abc', 11), ('def', 22), ('xyz', 99);
insert into t1 values (5, 'abc'), (7, 'xyz'), (9, 'oops');
insert into t3 values (11, 7), (22, 19);
select *, '|' from pragma_foreign_key_check x order by x.[table];
