create table a (id int not null, b_id int, myvalue varchar(max), primary key (id));
create table b (id int not null, bvalue varchar(max), primary key (id));
insert into a (b_id, myvalue) values (1, 'Test');
insert into a (b_id, myvalue) values (1, 'Test2');
insert into a (b_id, myvalue) values (1, 'Test3');
insert into b (bvalue) values ('btest');
select cc.id, cc.b_id, cc.myvalue, dd.bvalue from (select distinct a.id, a.b_id, a.myvalue from a join b on a.b_id = b.id where b.bvalue = 'btest') cc left outer join b dd on cc.b_id = dd.id;
select cc.id, cc.b_id, cc.myvalue from (select a.id, a.b_id, a.myvalue from a, b where a.b_id = b.id) cc left outer join b dd on cc.b_id = dd.id;
select cc.id, cc.b_id, cc.myvalue from (select distinct a.id, a.b_id, a.myvalue from a, b where a.b_id = b.id) cc left outer join b dd on cc.b_id = dd.id;
