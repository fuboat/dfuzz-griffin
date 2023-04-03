create table t1 (a int not null, b UNIQUE, primary key (a), unique (a));
insert into t1 (a, b) values (123, 'Four score and seven years ago...');
