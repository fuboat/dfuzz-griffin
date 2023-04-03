create table t1 (id numeric identity(1, 1) not null, field_1 bigint not null, field_2 varchar(255) not null, field_3 varchar(255) not null, primary key (id), constraint field_1 unique (field_1, field_2));
create table t2 (field_a bigint not null, field_b varchar(255) not null, field_c varchar(255) not null);
insert into t2 (field_a, field_b, field_c) values (1, 'a', '1a');
insert into t2 (field_a, field_b, field_c) values (2, 'b', '2b');
insert into t2 (field_a, field_b, field_c) values (3, 'c', '3c');
insert into t2 (field_a, field_b, field_c) values (4, 'd', '4d');
insert into t2 (field_a, field_b, field_c) values (5, 'e', '5e');
select * from t1;
