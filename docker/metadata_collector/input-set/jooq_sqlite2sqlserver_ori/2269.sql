create table t15 (x text collate nocase not null, y other, primary key (x));
insert into t15 (x, y) values ('abcde', 1), ('ab%de', 2), ('a_cde', 3), ('uvwxy', 11), ('uvwx%', 12), ('uvwx_', 13), ('_bcde', 21), ('%bcde', 22), ('abcd_', 31), ('abcd%', 32), ('ab%xy', 41);
select y from t15 where x like 'ab/%d%' escape '/';
select y from t15 where x like 'abcdx%%' escape 'x';
select y from t15 where x like 'abx%%' escape 'x' order by y;
select y from t15 where x like '/%bc%' escape '/';
