create global temporary table foo (f1 int, f2 int, f3 int, f4 int);
create index fooindex on foo(f1 desc, f2 asc, iif(f3 is not null, 1, 0), f3, iif(f4 is not null, 0, 1), f4);
create index foocover on foo(f1) include (f2, f3);
