create table t1 (a int identity(1, 1) not null, b text, c varchar(254) default null, primary key (a)) engine InnoDB; create index a on t1(b, c);;
insert into t1 values (1, 'lala lolo lili', 'oooo aaaa pppp');
insert into t1 values (2, 'asdf fdsa', 'lkjh fghj');
insert into t1 values (3, 'qpwoei', 'zmxnvb');
drop table t1;
