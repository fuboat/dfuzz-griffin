create table t2 (c1 smallint not null, c2 smallint, constraint idx unique (c1, c2));
insert into t2 values (1901, 1901), (1970, 1970), (1999, 1999), (2000, 2000), (2155, 2155);
insert into t2 values ('1902', '1902'), ('1971', '1971'), ('1998', '1998'), ('2001', '2001'), ('2154', '2154');
insert into t2 values (4, 4), (64, 64), (69, 69), (97, 97);
insert into t2 values ('05', '05'), ('65', '65'), ('75', '75'), ('95', '95');
insert into t2 values ('09', null), ('61', null), ('79', null), ('96', null);
update t2 set c2 = '2070' where (c2 = null and c1 = '1996');
update t2 set c1 = (c1 - 10) where t2.%%physloc%% in (select top 2 t2.%%physloc%% from t2 where (c1 > 1969 and c1 < 1980) order by c1);
