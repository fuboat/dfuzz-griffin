create table lseg_tbl (s lseg);
insert into lseg_tbl values ('[(1,2),(3,4)]');
insert into lseg_tbl values ('(0,0),(6,6)');
insert into lseg_tbl values ('10,-10 ,-3,-4');
insert into lseg_tbl values ('[-1e6,2e2,3e5, -4e1]');
insert into lseg_tbl values ('[(-10,2),(-10,3)]');
insert into lseg_tbl values ('[(0,-20),(30,-20)]');
insert into lseg_tbl values ('[(NaN,1),(NaN,90)]');
select * from lseg_tbl;
