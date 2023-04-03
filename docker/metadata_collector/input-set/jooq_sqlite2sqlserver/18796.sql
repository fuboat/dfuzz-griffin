begin transaction;
create table t1 (a int not null, b TEXT, c TEXT, primary key (a), unique (b, c));
create table fkey (to_tbl TEXT, to_col TEXT);
insert into [fkey] values ('t1', null);
commit;
select * from fkey;
