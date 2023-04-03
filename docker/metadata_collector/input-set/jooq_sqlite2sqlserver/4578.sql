create table c1 (a TEXT, b TEXT, foreign key (a) references p1 on update set null);
create table c2 (a TEXT, b TEXT, foreign key (a) references p1 on update cascade);
create table c3 (a TEXT, b TEXT, foreign key (a) references p1 on update set default);
insert into c1 values (1, 'i');
insert into c2 values (2, 'ii');
insert into c3 values (3, 'iii');
