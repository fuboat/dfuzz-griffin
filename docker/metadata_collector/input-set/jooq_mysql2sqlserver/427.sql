insert into articles (title, body) values ('MySQL Tutorial', 'DBMS stands for DataBase ...');
insert into articles (title, body) values ('MySQL Tutorial', 'DBMS stands for DataBase ...');
update articles set id = 0 where id = 1;
update articles set id = 1 where id = 0;
commit;
drop table articles;
create index idx1 on articles(title, body);
drop table articles;
