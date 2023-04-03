insert into blobs values ('one', 0x0102030405060708090A);
insert into blobs values ('two', 0x0A090807060504030201);
select v from blobs where rowid = 1;
