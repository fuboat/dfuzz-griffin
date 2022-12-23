select count(*) from stb partition by t2,t1 slimit 5 soffset 6;
select count(*),t2,t1 from stb partition by t2,t1 order by t2,t1 asc  slimit 5 soffset 0;
select count(*) from stb partition by t2,t1 order by t2 asc slimit 0 soffset 0;
select count(*) from stb partition by t2,t1 order by t2 asc slimit 5 soffset 10;
select t2, count(*) from stb partition by t2 order by t2 asc slimit 2 soffset 0;
select t2, count(*) from stb partition by t2 order by t2 desc slimit 2 soffset 0;
select count(*) from stb partition by t2 order by t2 asc slimit 2 soffset 1;
select count(*) from stb partition by t2 order by t2 desc slimit 2 soffset 1;
