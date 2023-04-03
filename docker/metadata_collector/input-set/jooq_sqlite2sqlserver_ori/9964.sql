create table t1 (xyz int not null, abc other, primary key (xyz), unique (abc));
insert into t1 (xyz, abc) values (123, 'Four score and seven years ago...');
