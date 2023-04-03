create table t2 (id_t2 bigint not null default '0', id_t1 bigint not null default '0', field_number tinyint not null default '0', primary key (id_t2, id_t1, field_number)) engine InnoDB; create index id_t1 on t2(id_t1);;
insert into t2 values (2231626, 64280, 0);
insert into t2 values (2231626, 64281, 0);
insert into t2 values (12346, 3, 1);
select * from t2;
