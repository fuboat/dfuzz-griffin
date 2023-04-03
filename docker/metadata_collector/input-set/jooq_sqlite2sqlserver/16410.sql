create table t1 (a text not null, b text, primary key (a), foreign key (b) references t1 (a));
insert into t1 values ('abc', null), ('xyz', 'abc');
update sqlite_master set sql = 'CREATE TABLE t1(
    a TEXT PRIMARY KEY,
    b TEXT,
    FOREIGN KEY(b COLLATE nocase) REFERENCES t1(a)
  )' where name = 't1';
select name from sqlite_master where sql like '%collate%';
update sqlite_master set sql = 'CREATE TABLE t1(
    a TEXT PRIMARY KEY,
    b TEXT,
    FOREIGN KEY(b ASC) REFERENCES t1(a)
  )' where name = 't1';
select name from sqlite_master where sql like '%ASC%';
create table t300 (id int not null, primary key (id));
