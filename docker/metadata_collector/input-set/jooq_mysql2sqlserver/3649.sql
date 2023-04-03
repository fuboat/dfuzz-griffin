create table t1 (fid int identity(1, 1) not null, g geometry not null, primary key (fid)) engine InnoDB;
select count(*) from t1;
select fid, g.STAsText() from t1 where g.STWithin(geometry::STGeomFromText('Polygon((40 40,60 40,60 60,40 40))', 0)) = 1 order by fid;
drop table t1;
