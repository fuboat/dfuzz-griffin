create table t1 (pk1 int identity(1, 1) not null, b bit, primary key (pk1)) engine archive;
select format(b, 'X') from t1 order by pk1;
drop table t1;
create table t1 (a bit, b bit) engine archive;
insert into t1 values (94, 46), (31, 438), (61, 152), (78, 123), (88, 411), (122, 118), (0, 177), (75, 42), (108, 67), (79, 349), (59, 188), (68, 206), (49, 345), (118, 380), (111, 368), (94, 468), (56, 379), (77, 133), (29, 399), (9, 363), (23, 36), (116, 390), (119, 368), (87, 351), (123, 411), (24, 398), (34, 202), (28, 499), (30, 83), (5, 178), (60, 343), (4, 245), (104, 280), (106, 446), (127, 403), (44, 307), (68, 454), (57, 135);
select (a + 0) from t1 order by a;
select (b + 0) from t1 order by b;
drop table t1;
create table t1 (dummyKey int identity(1, 1) not null, a001 tinyint, a010 tinyint, a012 tinyint, a015 tinyint, a016 tinyint, a017 tinyint, a019 tinyint, a029 tinyint, a030 tinyint, a031 tinyint, a032 tinyint, a042 tinyint, a043 tinyint, a044 tinyint, a3001 tinyint, a3002 tinyint, a3003 tinyint, a3004 tinyint, a3005 tinyint, a3021 tinyint, a3022 tinyint, a bit, b bit, c bit, d tinyint, e tinyint, f tinyint, g tinyint, h tinyint, i tinyint, j tinyint, k tinyint, l tinyint, m tinyint, n tinyint, o tinyint, a034 tinyint, primary key (dummyKey)) engine archive;
