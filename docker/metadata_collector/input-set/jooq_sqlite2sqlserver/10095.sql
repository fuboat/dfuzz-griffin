create table t1 (a int not null, b TEXT, primary key (a));
create unique index t1b on t1(b);
insert into t1 (a, b) values (123, 'Four score and seven years ago...');
