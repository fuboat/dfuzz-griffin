select first(ts, c1) from sr_stb where ts >= 1537146000000 and ts < now group by t1;
