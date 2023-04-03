create table SomeObject (a int not null, x as format(a, 'X'), primary key (a));
create index SomeObject_idx_00000078 on SomeObject(x);
