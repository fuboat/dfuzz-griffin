begin transaction;
create table t1 (a int not null, b other, c other, primary key (a), unique (b, c));
create table fkey (to_tbl other, to_col other);
insert into [fkey] values ('t1', null);
commit;
select * from fkey;
