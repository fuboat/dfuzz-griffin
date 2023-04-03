select dateadd(mm, 120, cast('2001-01-01 10:20:30.0' as datetime2)) c1, ('+10-0' + cast('2001-01-01 10:20:30.0' as datetime2)) c2, ('+10-0' + cast('2001-01-01 10:20:30.0' as datetime2)) c3;
