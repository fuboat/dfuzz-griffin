create table t6 (x other);
create view v1 as select * from t6;
create trigger v1_tr1 on v1 instead of insert as begin begin select 'no-op'; end; end;;
insert into v1 values ('a');
insert into v1 values ('b');
create trigger v1_tr2 on v1 instead of insert as begin begin insert into t6 values (new.x); end; end;;
insert into v1 values ('c');
insert into v1 values ('d');
