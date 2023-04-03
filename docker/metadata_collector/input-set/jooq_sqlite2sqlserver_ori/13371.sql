create table listhash (key int not null, id text, node int, primary key (key));
create unique index ididx on listhash(id);
