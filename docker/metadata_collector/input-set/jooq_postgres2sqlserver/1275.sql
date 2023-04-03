create table parent (a int);
alter table parent add b int identity(1, 1) not null;
exec sp_rename 'parent.b', c, 'COLUMN';
alter table parent add constraint a_pos check (a > 0);
alter table part add primary key (a);
