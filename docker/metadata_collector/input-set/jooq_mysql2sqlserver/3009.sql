create database secret_db;
create table secret_db.t1 (secret varchar(100));
insert into secret_db.t1 values ([Some Secret P4ssw0rd]);
grant insert on secret_db.t1 to test_ROLE;
insert into secret_db.t1 values ([|-|4><]);
select * from secret_db.t1 order by secret;
drop database secret_db;
