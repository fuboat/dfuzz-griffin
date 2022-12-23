select count(*) from ti_stb0 where tbname in ('ti_tb1', 'ti_tb300') and t1 > 2;
select count(*) from ti_tb0 where tbname in ('ti_tb1', 'ti_tb300');
select count(*), t1 from ti_stb0 where tbname in ('ti_tb1', 'ti_tb300') group by t1 order by t1 asc;
select count(*), t1 from ti_stb0 where tbname in ('ti_tb1', 'ti_tb1', 'ti_tb1', 'ti_tb2', 'ti_tb2', 'ti_tb3') group by t1 order by t1 asc;
select count(*), t1 from ti_stb0 where tbname in ('tbname in', 'ti_tb1', 'ti_stb0') group by t1 order by t1;
select count(*), t1 from ti_stb0 where tbname in ('tbname in', 'ti_tb1', 'ti_stb0', 'ti_tb2') and c8 like 'binary%' group by t1 order by t1 asc;
select count(*), t1 from ti_stb0 where tbname in ('ti_tb0', 'TI_tb1', 'TI_TB2') group by t1 order by t1;
select count(*), t1 from ti_stb0 where tbname in ('ti_tb1', 'ti_tb300') and tbname in ('ti_tb5', 'ti_tb1000') group by t1 order by t1 asc;
