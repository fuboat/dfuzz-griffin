create table articles (id bigint identity(1, 1) not null, title varchar(200), body text, primary key (id)) engine InnoDB;
insert into articles (title, body) values ('MySQL Tutorial', 'DBMS stands for MySQL DataBase ...'), ('How To Use MySQL Well', 'After you went through a ...'), ('Optimizing MySQL', 'In this tutorial we will show ...'), ('1001 MySQL Tricks', 'How to use full-text search engine'), ('Go MySQL Tricks', 'How to use full text search engine');
drop table articles;
