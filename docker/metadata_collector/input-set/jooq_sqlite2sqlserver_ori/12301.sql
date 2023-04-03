create table t1 (x other, y other, z other);
create index i2 on t1(x, y, (cast(z as varchar(max)) + cast([abc] as varchar(max))));
create index i3 on t1([w]);
create index i4 on t1(x) where z = [w];
