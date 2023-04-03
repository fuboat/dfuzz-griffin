create table t0 (a int not null, b text, primary key (a));
create table dir (f other, t other, imin other, imax other);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't0' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't0' and type <> 'trigger') order by rowid;
insert into dir values ('test.db0', 't0', 1, 10);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
insert into dir values ('test.db1', 't1', 11, 20);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into dir values ('test.db2', 't2', 21, 30);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't3' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't3' and type <> 'trigger') order by rowid;
insert into aux.t3 select * from t0 where a between 31 and 40;
insert into dir values ('test.db3', 't3', 31, 40);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't4' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't4' and type <> 'trigger') order by rowid;
insert into dir values ('test.db4', 't4', 41, 50);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't5' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't5' and type <> 'trigger') order by rowid;
insert into dir values ('test.db5', 't5', 51, 60);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't6' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't6' and type <> 'trigger') order by rowid;
insert into dir values ('test.db6', 't6', 61, 70);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't7' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't7' and type <> 'trigger') order by rowid;
insert into dir values ('test.db7', 't7', 71, 80);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't8' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't8' and type <> 'trigger') order by rowid;
insert into dir values ('test.db8', 't8', 81, 90);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't9' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't9' and type <> 'trigger') order by rowid;
insert into dir values ('test.db9', 't9', 91, 100);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't10' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't10' and type <> 'trigger') order by rowid;
insert into dir values ('test.db10', 't10', 101, 110);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't11' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't11' and type <> 'trigger') order by rowid;
insert into dir values ('test.db11', 't11', 111, 120);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't12' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't12' and type <> 'trigger') order by rowid;
insert into dir values ('test.db12', 't12', 121, 130);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't13' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't13' and type <> 'trigger') order by rowid;
insert into dir values ('test.db13', 't13', 131, 140);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't14' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't14' and type <> 'trigger') order by rowid;
insert into dir values ('test.db14', 't14', 141, 150);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't15' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't15' and type <> 'trigger') order by rowid;
insert into dir values ('test.db15', 't15', 151, 160);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't16' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't16' and type <> 'trigger') order by rowid;
insert into dir values ('test.db16', 't16', 161, 170);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't17' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't17' and type <> 'trigger') order by rowid;
insert into dir values ('test.db17', 't17', 171, 180);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't18' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't18' and type <> 'trigger') order by rowid;
insert into dir values ('test.db18', 't18', 181, 190);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't19' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't19' and type <> 'trigger') order by rowid;
insert into dir values ('test.db19', 't19', 191, 200);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't20' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't20' and type <> 'trigger') order by rowid;
insert into dir values ('test.db20', 't20', 201, 210);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't21' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't21' and type <> 'trigger') order by rowid;
insert into dir values ('test.db21', 't21', 211, 220);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't22' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't22' and type <> 'trigger') order by rowid;
insert into dir values ('test.db22', 't22', 221, 230);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't23' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't23' and type <> 'trigger') order by rowid;
insert into dir values ('test.db23', 't23', 231, 240);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't24' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't24' and type <> 'trigger') order by rowid;
insert into dir values ('test.db24', 't24', 241, 250);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't25' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't25' and type <> 'trigger') order by rowid;
insert into dir values ('test.db25', 't25', 251, 260);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't26' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't26' and type <> 'trigger') order by rowid;
insert into dir values ('test.db26', 't26', 261, 270);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't27' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't27' and type <> 'trigger') order by rowid;
insert into dir values ('test.db27', 't27', 271, 280);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't28' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't28' and type <> 'trigger') order by rowid;
insert into dir values ('test.db28', 't28', 281, 290);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't29' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't29' and type <> 'trigger') order by rowid;
insert into dir values ('test.db29', 't29', 291, 300);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't30' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't30' and type <> 'trigger') order by rowid;
insert into dir values ('test.db30', 't30', 301, 310);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't31' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't31' and type <> 'trigger') order by rowid;
insert into dir values ('test.db31', 't31', 311, 320);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't32' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't32' and type <> 'trigger') order by rowid;
insert into dir values ('test.db32', 't32', 321, 330);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't33' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't33' and type <> 'trigger') order by rowid;
insert into dir values ('test.db33', 't33', 331, 340);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't34' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't34' and type <> 'trigger') order by rowid;
insert into dir values ('test.db34', 't34', 341, 350);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't35' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't35' and type <> 'trigger') order by rowid;
insert into dir values ('test.db35', 't35', 351, 360);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't36' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't36' and type <> 'trigger') order by rowid;
insert into dir values ('test.db36', 't36', 361, 370);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't37' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't37' and type <> 'trigger') order by rowid;
insert into dir values ('test.db37', 't37', 371, 380);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't38' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't38' and type <> 'trigger') order by rowid;
insert into dir values ('test.db38', 't38', 381, 390);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't39' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't39' and type <> 'trigger') order by rowid;
insert into dir values ('test.db39', 't39', 391, 400);
select * from [temp].sqlite_master where (name = 's1' and sql = 'CREATE VIRTUAL TABLE s1 USING swarmvtab(''SELECT * FROM dir'')') order by rowid;
select * from [temp].sqlite_master where (name = 's1' and sql = 'CREATE VIRTUAL TABLE s1 USING swarmvtab(''SELECT * FROM dir'')') order by rowid;
select * from (select * from dir) [alias_8177] order by 3;
select * from [temp].sqlite_master where (name = 'x1' and sql = 'CREATE VIRTUAL TABLE x1 USING swarmvtab(''SELECT * FROMdir'')') order by rowid;
select * from [temp].sqlite_master where (name = 'x1' and sql = 'CREATE VIRTUAL TABLE x1 USING swarmvtab(''SELECT * FROMdir'')') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_master where (name = 'x1' and sql = 'CREATE VIRTUAL TABLE x1 USING swarmvtab(''SELECT * FROMdir'', ''fetchdb'')') order by rowid;
select * from [temp].sqlite_master where (name = 'x1' and sql = 'CREATE VIRTUAL TABLE x1 USING swarmvtab(''SELECT * FROMdir'', ''fetchdb'')') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_master where (name = 'xyz' and sql = 'CREATE VIRTUAL TABLE xyz USING swarmvtab(
    ''VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
    '', ''fetch_db_no_such_function''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'xyz' and sql = 'CREATE VIRTUAL TABLE xyz USING swarmvtab(
    ''VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
    '', ''fetch_db_no_such_function''
  )') order by rowid;
select * from (values ([test.db1], [t1], 1, 10), ([test.db2], [t1], 11, 20)) [v] ([c1], [c2], [c3], [c4]) order by 3;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_master where (name = 'xyz' and sql = 'CREATE VIRTUAL TABLE xyz USING swarmvtab(
    ''VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
    '', ''fetch_db''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'xyz' and sql = 'CREATE VIRTUAL TABLE xyz USING swarmvtab(
    ''VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
    '', ''fetch_db''
  )') order by rowid;
select * from (values ([test.db1], [t1], 1, 10), ([test.db2], [t1], 11, 20)) [v] ([c1], [c2], [c3], [c4]) order by 3;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
insert into aux.t1 values (1, null);
insert into aux.t1 values (2, null);
insert into aux.t1 values (9, null);
select * from [temp].sqlite_master where (name = 'xyz' and sql = 'CREATE VIRTUAL TABLE xyz USING swarmvtab(
    ''VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
    '', ''fetch_db''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'xyz' and sql = 'CREATE VIRTUAL TABLE xyz USING swarmvtab(
    ''VALUES
        ("test.db1", "t1", 1, 10),
        ("test.db2", "t1", 11, 20)
    '', ''fetch_db''
  )') order by rowid;
select * from (values ([test.db1], [t1], 1, 10), ([test.db2], [t1], 11, 20)) [v] ([c1], [c2], [c3], [c4]) order by 3;
