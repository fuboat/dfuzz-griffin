create table abc (a int not null, x other, y other, primary key (a));
create unique index abc1 on abc(((('x' + cast(x as varchar(max)))) collate nocase));
insert into abc values (1, 'one', 'two');
[ The ON DUPLICATE KEY IGNORE/UPDATE clause cannot be emulated when inserting into non-updatable tables : abc ];
select * from abc;
