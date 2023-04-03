insert into t1 (message) values ([testbug]), ([testbug foobar]);
drop table t1;
create table t3 (id int identity(1, 1) not null, forum int not null default '0', betreff varchar(70) not null default '', primary key (id)) engine InnoDB default charset utf8 auto_increment 996; create index forum on t3(forum); create index betreff on t3(betreff);;
