create table artists (id int identity(1, 1) not null, name varchar(255), primary key (id));
create table albums (id int identity(1, 1) not null, name varchar(255), artist_id int, primary key (id), foreign key (artist_id) references artists);
insert into artists (name) values ('Ar');
insert into albums (name, artist_id) values ('Al', 1);
