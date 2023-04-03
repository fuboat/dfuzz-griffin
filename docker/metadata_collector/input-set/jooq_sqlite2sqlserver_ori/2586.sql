create table log (x other);
create trigger tr_bd on p1 for delete as begin begin insert into log values ('delete'); end; end;;
insert into p1 values ('a', 'A'), ('b', 'B'), ('c', 'C');
delete from p1 where one = 'a';
