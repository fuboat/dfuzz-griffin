create table data (x other, y other, z other);
create view t1 as select * from data;
create trigger t1_insert on t1 instead of insert as begin begin insert into data values (new.x, new.y, new.z); end; end;;
create trigger t1_update on t1 instead of update as begin begin insert into log values (((cast(old.z as varchar(max)) + '->') + cast(new.z as varchar(max)))); end; end;;
create table log (t text);
insert into t1 values (1, 'i', 'one');
insert into t1 values (2, 'ii', 'two');
insert into t1 values (3, 'iii', 'three');
insert into t1 values (4, 'iv', 'four');
