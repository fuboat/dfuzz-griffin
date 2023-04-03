create table test (i int not null, t text, primary key (i));
insert into test values (5, 'apple'), (7, 'pear'), (11, 'banana');
update test set t = 'pear_hot_updated' where i = 7;
drop table test;
