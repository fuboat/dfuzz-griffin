create table ab (a other, b other, unique (a, b));
commit;
select count(*) from ab;
rollback;
select count(*) from ab;
