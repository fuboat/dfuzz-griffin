create table ab (a TEXT, b TEXT, unique (a, b));
commit;
select count(*) from ab;
rollback;
select count(*) from ab;
