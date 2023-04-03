drop table t1;
create table [t1] ([col_int] int, pk int identity(1, 1) not null, [col_char_12_key] char(12), [col_int_key] int, [col_char_12] char(12), primary key (pk)) engine InnoDB; create index [t1_col_char_12_key_idx] on [t1]([col_char_12_key]); create index [t1_col_int_key_idx] on [t1]([col_int_key]);;
insert into t1 values (183173120, null, 'abcd', 1, 'efghijk'), (1, null, 'lmno', 2, 'p');
