select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    columns=4
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    columns=4
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    header=1
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    header=1
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    header=false
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    header=false
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    header,
    schema=''CREATE TABLE x(x0,x1,x2,x3,x4)'',
    columns=5
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1 USING csv(
    data=
''a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    header,
    schema=''CREATE TABLE x(x0,x1,x2,x3,x4)'',
    columns=5
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't2' and sql = 'CREATE VIRTUAL TABLE t2 USING csv(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    columns=4,
    schema=''CREATE TABLE t2(a INT, b TEXT, c REAL, d BLOB)''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't2' and sql = 'CREATE VIRTUAL TABLE t2 USING csv(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    columns=4,
    schema=''CREATE TABLE t2(a INT, b TEXT, c REAL, d BLOB)''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't3' and sql = 'CREATE VIRTUAL TABLE t3 USING csv(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    columns=4,
    schema=
      ''CREATE TABLE t3(a PRIMARY KEY,b TEXT,c TEXT,d TEXT) WITHOUT ROWID'',
    testflags=1
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't3' and sql = 'CREATE VIRTUAL TABLE t3 USING csv(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
'',
    columns=4,
    schema=
      ''CREATE TABLE t3(a PRIMARY KEY,b TEXT,c TEXT,d TEXT) WITHOUT ROWID'',
    testflags=1
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't4' and sql = 'CREATE VIRTUAL TABLE t4 USING csv_wr(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16'',
    columns=4,
    schema=
      ''CREATE TABLE t3(a,b,c,d,PRIMARY KEY(a,b)) WITHOUT ROWID'',
    testflags=1
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't4' and sql = 'CREATE VIRTUAL TABLE t4 USING csv_wr(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16'',
    columns=4,
    schema=
      ''CREATE TABLE t3(a,b,c,d,PRIMARY KEY(a,b)) WITHOUT ROWID'',
    testflags=1
  )') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
begin try drop table t4 end try begin catch if error_number() != 3701 throw; end catch;
select * from [temp].sqlite_master where (name = 't4' and sql = 'CREATE VIRTUAL TABLE t4 USING csv_wr(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16'',
    columns=4,
    schema=
      ''CREATE TABLE t3(a,b,c,d,PRIMARY KEY(b)) WITHOUT ROWID'',
    testflags=1
  )') order by rowid;
select * from [temp].sqlite_master where (name = 't4' and sql = 'CREATE VIRTUAL TABLE t4 USING csv_wr(
    data=
''1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16'',
    columns=4,
    schema=
      ''CREATE TABLE t3(a,b,c,d,PRIMARY KEY(b)) WITHOUT ROWID'',
    testflags=1
  )') order by rowid;
begin try drop table t5 end try begin catch if error_number() != 3701 throw; end catch;
select * from [temp].sqlite_master where (name = 't5' and sql = 'CREATE VIRTUAL TABLE t5 USING csv_wr(
      data=
      ''1,2,3,4
      5,6,7,8
      9,10,11,12
      13,14,15,16'',
      columns=4,
      schema=
      ''CREATE TABLE t3(a,b,c,d) WITHOUT ROWID'',
      testflags=1
      )') order by rowid;
select * from [temp].sqlite_master where (name = 't5' and sql = 'CREATE VIRTUAL TABLE t5 USING csv_wr(
      data=
      ''1,2,3,4
      5,6,7,8
      9,10,11,12
      13,14,15,16'',
      columns=4,
      schema=
      ''CREATE TABLE t3(a,b,c,d) WITHOUT ROWID'',
      testflags=1
      )') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1
  USING csv(filename=''FileDoesNotExist.csv'')') order by rowid;
select * from [temp].sqlite_master where (name = 't1' and sql = 'CREATE VIRTUAL TABLE t1
  USING csv(filename=''FileDoesNotExist.csv'')') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_master where (name = 'trent' and sql = 'CREATE VIRTUAL TABLE trent USING csv(data=''1'')') order by rowid;
select * from [temp].sqlite_master where (name = 'trent' and sql = 'CREATE VIRTUAL TABLE trent USING csv(data=''1'')') order by rowid;
