create table t2 (id bigint identity(1, 1) not null, id2 bigint default null, item varchar(255) default null, primary key (id)) engine InnoDB; create index item on t2(item);;
insert into t2 values (1, 1, 'sushi');
insert into t2 values (2, 1, 'Bolo de Chocolate');
insert into t2 values (3, 1, 'Feijoada');
insert into t2 values (4, 1, 'Mousse de Chocolate');
insert into t2 values (5, 2, 'um copo de Vodka');
insert into t2 values (6, 2, 'um chocolate Snickers');
insert into t2 values (7, 1, 'Bife');
insert into t2 values (8, 1, 'Pizza de Salmao');
