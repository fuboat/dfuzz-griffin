create table innodb_analyze (a int, b int) engine InnoDB; create index [innodb_analyze_a_idx] on innodb_analyze(a); create index [innodb_analyze_b_a_idx] on innodb_analyze(b, a);;
insert into innodb_analyze values (1, 1), (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (8, 1), (8, 8), (8, 2), (7, 1), (1, 4), (3, 5);
drop table innodb_analyze;
