create table test_innodb_stats (a int) engine INNODB stats_persistent 1; create index a_key on test_innodb_stats(a);;
