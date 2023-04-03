create table Item (a int not null, b float null, c int not null default 0, primary key (a));
create table Undo (UndoAction text);
insert into Item values (1, 38205.60865, 340);
delete from Item where a = 1;
select * from Undo;
