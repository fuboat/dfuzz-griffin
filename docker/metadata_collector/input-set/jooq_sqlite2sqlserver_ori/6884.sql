create table t1 (a other, check (((a) collate mycollate) in ('one', 'two', 'three')));
