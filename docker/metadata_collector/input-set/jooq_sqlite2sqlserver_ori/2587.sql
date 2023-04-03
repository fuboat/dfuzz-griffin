begin transaction;
create table log (a other, b other, c other);
insert into [tbl] values (1, 2, 3);
create trigger the_trigger on tbl for delete as begin begin insert into log values (1, 2, 3); end; end;;
commit;
delete from tbl where a = 1;
