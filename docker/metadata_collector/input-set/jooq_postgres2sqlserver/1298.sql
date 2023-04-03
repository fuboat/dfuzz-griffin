create view static_view as select cast('foo' as text) col;
create or alter view static_view as select cast('bar' as text) col;
