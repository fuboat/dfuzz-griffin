select ts,c1,min(c2) from ts_stb0;
select * from ts_stb0 where ts <> 1537146000000;
select _wstart, first(c1), last(c1), (1537325400 - 1537146000)/(5*60) v from ts_tb0 where ts >= 1537146000000 and ts < 1537325400000 interval(5m) fill(value, -1, -1);
select _wstart, first(c1), last(c1), (1537325400 - 1537146000)/(5*60) v from ts_tb0 where ts >= 1537146000000 and ts < 1537325400000 interval(5m) fill(value, NULL, NULL);
