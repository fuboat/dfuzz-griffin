create table innodb_analyze (a int, b int, c char(50)) engine InnoDB; create index [innodb_analyze_a_idx] on innodb_analyze(a); create index [innodb_analyze_b_a_idx] on innodb_analyze(b, a);;
commit;
drop table innodb_analyze;
