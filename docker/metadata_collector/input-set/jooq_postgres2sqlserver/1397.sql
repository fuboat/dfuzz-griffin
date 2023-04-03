create table foo (a int not null, b text, primary key (a));
create table bar (a int not null, foreign key (a) references foo);
insert into foo values (42);
create table foo (a int not null, b text, primary key (a));
create table bar (a int not null, foreign key (a) references foo);
insert into foo values (42);
create table foo (a int not null, b text, primary key (a));
create table bar (a int not null, foreign key (a) references foo);
insert into foo values (42);
