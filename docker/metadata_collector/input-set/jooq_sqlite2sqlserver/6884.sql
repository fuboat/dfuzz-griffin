create table t1 (a TEXT, check (((a) collate mycollate) in ('one', 'two', 'three')));
