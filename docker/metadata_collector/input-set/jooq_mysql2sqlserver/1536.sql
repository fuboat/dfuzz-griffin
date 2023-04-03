create table tab1 (pk int not null, linestring_key geometry not null, linestring_nokey geometry not null, primary key (pk)) engine InnoDB;
insert into tab1 (pk, linestring_key, linestring_nokey) values (1, geometry::STGeomFromText('POINT(10 10) ', 0), geometry::STGeomFromText('POINT(10 10) ', 0));
