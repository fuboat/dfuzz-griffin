create table t1 (id int not null, grp_id other, primary key (id));
create index i1 on t1(grp_id);
create view lll as select row_number() over (partition by grp_id order by (select 1)), grp_id, id from t1;
insert into t1 values (1, 2), (2, 3), (3, 3), (4, 1), (5, 1), (6, 1), (7, 1), (8, 1), (9, 3), (10, 3), (11, 2), (12, 3), (13, 3), (14, 2), (15, 1), (16, 2), (17, 1), (18, 2), (19, 3), (20, 2);
select * from lll;
select * from lll where grp_id = 2;
