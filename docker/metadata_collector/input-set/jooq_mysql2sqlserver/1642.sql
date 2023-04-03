create table bug57252 (a int) engine INNODB stats_persistent 0; create index akey on bug57252(a);;
select cardinality from information_schema.statistics where (table_name = 'bug57252' and index_name = 'akey');
drop table bug57252;
